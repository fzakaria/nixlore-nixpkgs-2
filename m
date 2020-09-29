From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] klipper: init at 0.8.0
Date: Tue, 29 Sep 2020 17:56:59 +0000
Message-ID: <98917.rc496932434@nixpkgs.nixlore.dev>
In-Reply-To: <98917.rc496923802@nixpkgs.nixlore.dev>
References: <98917@nixpkgs.nixlore.dev> <98917.rc496923802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98917#discussion_r496932434
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/klipper/default.nix b/pkgs/servers/klipper/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "KevinOConnor";
> +    repo = "klipper";
> +    rev = "v${version}";
> +    sha256 = "1ijy2ij9yii5hms10914i614wkjpsy0k4rbgnm6l594gphivdfm7";
> +  } + "/klippy";
> +
> +  nativeBuildInputs = [ (python2.withPackages (p: with p; [ cffi pyserial greenlet jinja2 ])) ];

They're slowly working towards it: https://github.com/KevinOConnor/klipper/pull/3278

I'll link it in the code
