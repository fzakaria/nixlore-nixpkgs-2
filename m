From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tor: fixes for settings.HidServAuth
Date: Mon, 10 May 2021 21:51:37 +0000
Message-ID: <122439.c837401615@nixpkgs.nixlore.dev>
In-Reply-To: <122439@nixpkgs.nixlore.dev>
References: <122439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122439#issuecomment-837401615
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @tomfitzhenry you may still want to use removeSuffix ".onion" v.onion + ".onion" or remove the ? in (\\.onion)?

Done. I opted for the latter, to avoid the maintenance burden of allowing different input types. This is consistent with torrc. Removing support for hostnames without ".onion" won't break anyone, since this functionality does not currently work anyway.
