From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: mostly noop: refer to `src.name` or similar in `sourceRoot` where appropriate, part 3
Date: Wed, 09 Aug 2023 23:23:26 +0000
Message-ID: <247977.rc1289349737@nixpkgs.nixlore.dev>
In-Reply-To: <247977.rc1288233788@nixpkgs.nixlore.dev>
References: <247977@nixpkgs.nixlore.dev> <247977.rc1288233788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247977#discussion_r1289349737
X-GitHub-Login: AndersonTorres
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

> but what makes you think you hold the authority to decide that yourself

I don't like the tone of your "having authority" as coercitive here.

First, because I'm not a BDFL, so any privileges I have as committer can be revoked potentially at any time.

Second, almost anything I can do is not hard to be undone by other person.

Third, what type of authority you are talking about? You said you agreed on the technical reasons, and I was arguing on technical reasons all along.

Fourth, English is not my native language. I just meant to say I will pass over this and not to pursue the merits and demerits of this particular issue, jumping to the next.
