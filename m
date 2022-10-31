From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonRelaxDepsHook: improve Requires-Dist parsing
Date: Mon, 31 Oct 2022 19:01:25 +0000
Message-ID: <198802.c1297536424@nixpkgs.nixlore.dev>
In-Reply-To: <198802@nixpkgs.nixlore.dev>
References: <198802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198802#issuecomment-1297536424
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I didn't have a better idea to fix this for now than to make the regexp worse. As mentioned I don't know whether we can make it even worse than it is without sacrificing maintainability entirely. But I also don't know whether we'll need too -- it might be that with this set of improvements we've reached a "good enough" point, at least for the time being.
