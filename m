From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unifi-protect-backup: init at 0.7.1
Date: Tue, 19 Jul 2022 22:48:01 +0000
Message-ID: <181921.rc925015303@nixpkgs.nixlore.dev>
In-Reply-To: <181921.patch.73ad01f7d37b@nixpkgs.nixlore.dev>
References: <181921@nixpkgs.nixlore.dev> <181921.patch.73ad01f7d37b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181921#discussion_r925015303
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/backup/unifi-protect-backup/default.nix b/pkgs/applications/backup/unifi-protect-backup/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  propagatedBuildInputs = with python3.pkgs; [
> +    aiocron
> +    click
> +    pyunifiprotect
> +  ];
> +
> +  format = "pyproject";

We put the format just below pname and version.
