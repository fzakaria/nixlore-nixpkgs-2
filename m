From: "JOOpdenhoevel" <JOOpdenhoevel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgbackup: add extraPackages option
Date: Mon, 14 Jun 2021 18:17:47 +0000
Message-ID: <126759.rc651172740@nixpkgs.nixlore.dev>
In-Reply-To: <126759.rc650554695@nixpkgs.nixlore.dev>
References: <126759@nixpkgs.nixlore.dev> <126759.rc650554695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126759#discussion_r651172740
X-GitHub-Login: JOOpdenhoevel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
> @@ -555,6 +553,19 @@ in {
> [...]
> +            defaultText = literalExample "[];";
> +            example = literalExample ''
> +              with pkgs; [
> +                btrfs-progs
> +              ]
> +            '';
> +            description = ''
> +              Extra packages to be added to the service script path. For example, this might be useful to create a BTRFS snapshot of your data in the <literal>$preHook</literal>.

I'll add this.
