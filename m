From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pika-backup: init at 0.2.1
Date: Tue, 09 Mar 2021 18:39:57 +0000
Message-ID: <115573.rc590624554@nixpkgs.nixlore.dev>
In-Reply-To: <115573.rc590622619@nixpkgs.nixlore.dev>
References: <115573@nixpkgs.nixlore.dev> <115573.rc590622619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115573#discussion_r590624554
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/backup/pika-backup/default.nix b/pkgs/applications/backup/pika-backup/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +  };
> +
> +  patches = [
> +    (substituteAll {
> +      src = ./borg-path.patch;
> +      borg = "${borgbackup}/bin/borg";
> +    })
> +  ];

It can. But that makes it less obvious when things break. That's why I prefer patches.
