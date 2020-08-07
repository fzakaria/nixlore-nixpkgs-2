From: "tokudan" <tokudan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] borgbackup: Allow backup of data streams
Date: Fri, 07 Aug 2020 21:21:38 +0000
Message-ID: <94685.rc467274054@nixpkgs.nixlore.dev>
In-Reply-To: <94685.rc465979377@nixpkgs.nixlore.dev>
References: <94685@nixpkgs.nixlore.dev> <94685.rc465979377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94685#discussion_r467274054
X-GitHub-Login: tokudan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
> @@ -243,6 +255,16 @@ in {
> [...]
> +            description = ''
> +              Backup the stdout of this program instead of filesystem paths.
> +              You must set <option>paths</option> to <literal>-</literal>
> +              to use this option.
> +            '';
> +            example = "/path/to/createZFSsend.sh";
> +          };
> +

I'll try to do that this weekend
