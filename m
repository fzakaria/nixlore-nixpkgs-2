From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Safe and readable ExecStart for systemd proposal
Date: Sun, 09 Jan 2022 10:29:07 +0000
Message-ID: <154123.c1008270935@nixpkgs.nixlore.dev>
In-Reply-To: <154123@nixpkgs.nixlore.dev>
References: <154123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154123#issuecomment-1008270935
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this sounds like a very good idea. not sure about calling the marker attr `substitute` though and what to do about string-coercible attrsets. maybe we should take inspiration from the module system and use a `{ type = "_rawArgument"; value = "%i"; }` and a wrapper function `rawArg`? but that's going into bikeshedding :)
