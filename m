From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rizin, cutter: wrapper fixes, set meta.mainProgram
Date: Sun, 13 Aug 2023 17:18:51 +0000
Message-ID: <248923.rc1292828535@nixpkgs.nixlore.dev>
In-Reply-To: <248923.patch.83749c36a09b@nixpkgs.nixlore.dev>
References: <248923@nixpkgs.nixlore.dev> <248923.patch.83749c36a09b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248923#discussion_r1292828535
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/rizin/wrapper.nix b/pkgs/development/tools/analysis/rizin/wrapper.nix
> @@ -11,10 +11,13 @@
>  , rizin ? null

I will not complain about this today, however `? null` should be avoided.
