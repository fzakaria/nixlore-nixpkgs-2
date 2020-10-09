From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] klipper: init at 0.8.0
Date: Fri, 09 Oct 2020 10:29:29 +0000
Message-ID: <98917.rc502336298@nixpkgs.nixlore.dev>
In-Reply-To: <98917.patch.85c15c4ccbd9@nixpkgs.nixlore.dev>
References: <98917@nixpkgs.nixlore.dev> <98917.patch.85c15c4ccbd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98917#discussion_r502336298
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/klipper/default.nix b/pkgs/servers/klipper/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "KevinOConnor";
> +    repo = "klipper";
> +    rev = "v${version}";
> +    sha256 = "1ijy2ij9yii5hms10914i614wkjpsy0k4rbgnm6l594gphivdfm7";
> +  };
> +
> +  sourceRoot = "source/klippy";

This looks like it is not klipper, what is packaged, but rather just one of its components klippy?
