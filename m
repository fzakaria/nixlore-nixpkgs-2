From: "Luz" <Luz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-cli: 0.6.1 -> 0.8.0-unstable-2023-10-11
Date: Thu, 20 Jul 2023 20:45:11 +0000
Message-ID: <244417.rc1269944332@nixpkgs.nixlore.dev>
In-Reply-To: <244417.rc1268747904@nixpkgs.nixlore.dev>
References: <244417@nixpkgs.nixlore.dev> <244417.rc1268747904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244417#discussion_r1269944332
X-GitHub-Login: Luz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/radicle-cli/default.nix b/pkgs/applications/version-management/radicle-cli/default.nix
> @@ -2,86 +2,38 @@
> [...]
> +  doCheck = false;
>  
>    meta = {
>      description = "Command-line tooling for Radicle, a decentralized code collaboration network";
>      homepage = "https://radicle.xyz";
> -    license = lib.licenses.gpl3Plus;
> -    maintainers = with lib.maintainers; [ amesgen ];
> +    license = lib.licenses.mit;

If i understand this correctly, we could do two steps:
1) Change to `fetchGit` and use the git repo on radicle's server: https://seed.radicle.xyz/z3gqcJUoA1n9HaHKufZs5FCSGazv5.git
2) Change to `fetchRadicle` (which probably doesnt exist yet) and use the source of truth according gsaslis
Should I do "1)"?
