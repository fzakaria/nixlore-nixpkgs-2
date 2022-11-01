From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nsz: init at 4.1.0
Date: Tue, 01 Nov 2022 21:16:27 +0000
Message-ID: <198658.rc1010909510@nixpkgs.nixlore.dev>
In-Reply-To: <198658.rc1009852184@nixpkgs.nixlore.dev>
References: <198658@nixpkgs.nixlore.dev> <198658.rc1009852184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198658#discussion_r1010909510
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nsz/default.nix b/pkgs/development/python-modules/nsz/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  src = fetchFromGitHub rec {
> +    owner = "nicoboss";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "sha256-tdngXV+VUOAkg3lF2NOmw0mBeSEE+YpUfuKukTKcPnM=";
> +  };
> +
> +  # doCheck = false;

I'm impressed that I saw it, and still missed it. Should be done now.
