From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] klipper: init at 0.8.0
Date: Thu, 08 Oct 2020 07:38:26 +0000
Message-ID: <98917.rc501508989@nixpkgs.nixlore.dev>
In-Reply-To: <98917.patch.85c15c4ccbd9@nixpkgs.nixlore.dev>
References: <98917@nixpkgs.nixlore.dev> <98917.patch.85c15c4ccbd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98917#discussion_r501508989
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/klipper/default.nix b/pkgs/servers/klipper/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  version = "0.8.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "KevinOConnor";
> +    repo = "klipper";
> +    rev = "v${version}";
> +    sha256 = "1ijy2ij9yii5hms10914i614wkjpsy0k4rbgnm6l594gphivdfm7";
> +  } + "/klippy";

I think there is a `sourceDir` or `sourcePath` option that we should use instead.
