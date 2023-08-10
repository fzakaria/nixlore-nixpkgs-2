From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: mostly noop: refer to `src.name` or similar in `sourceRoot` where appropriate, part 3
Date: Thu, 10 Aug 2023 10:23:26 +0000
Message-ID: <247977.rc1289912442@nixpkgs.nixlore.dev>
In-Reply-To: <247977.rc1288233788@nixpkgs.nixlore.dev>
References: <247977@nixpkgs.nixlore.dev> <247977.rc1288233788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247977#discussion_r1289912442
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/backup/proxmox-backup-client/default.nix b/pkgs/applications/backup/proxmox-backup-client/default.nix
> @@ -16,38 +16,45 @@
> [...]
> +in
> +
>  rustPlatform.buildRustPackage rec {
>    pname = "proxmox-backup-client";
> -  version = "3.0.1";
> +  inherit version;
>  
> -  srcs = [

> I don't like the tone of your "having authority" as coercitive here.

I said it this way because of the phrasing "For now I will allow this ...", I didn't mean to attack you, I just wanted to tell you that this comes of unfriendly.

> Third, what type of authority you are talking about? You said you agreed on the technical reasons, and I was arguing on technical reasons all along.

As I said above the way you phrased it let it sound like that, but it's fine, no worries. 

> Fourth, English is not my native language. I just meant to say I will pass over this and not to pursue the merits and demerits of this particular issue, jumping to the next.

Mine neither. 
No hard feelings. 

I would suggest moving this conversation to matrix if you want further discussion to not spam everyone else here with the noise.
