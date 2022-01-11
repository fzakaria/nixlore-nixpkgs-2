From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build `darwin.diskdev_cmds` on M1 macbook
Date: Tue, 11 Jan 2022 18:37:20 +0000
Message-ID: <145168.c1010250781@nixpkgs.nixlore.dev>
In-Reply-To: <145168@nixpkgs.nixlore.dev>
References: <145168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145168#issuecomment-1010250781
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm on `x86` so I didn't catch this with my other fixes. `x86` had broken zsh after #154129. The fix for `x86` so far was, per #154302/#154403 to conditionally disable `yodl`. I suspect something other than `yodl` in https://github.com/NixOS/nixpkgs/pull/154129/files#diff-4729946dfb04b5a1978192a523cbbed5ed8b3ef2df4966b844411f728d297b35R1-R13 is now pulling this issue into play for `zsh` on M1. 

Edit: per https://github.com/NixOS/nixpkgs/issues/145168#issuecomment-1010128804, it's `util-linux`.
