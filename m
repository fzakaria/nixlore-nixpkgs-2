From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sublime-music: init at 0.11.0
Date: Sat, 25 Jul 2020 20:59:21 +0000
Message-ID: <93817.rc460446133@nixpkgs.nixlore.dev>
In-Reply-To: <93817.patch.3dd951c50e71@nixpkgs.nixlore.dev>
References: <93817@nixpkgs.nixlore.dev> <93817.patch.3dd951c50e71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93817#discussion_r460446133
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dataclasses-json/default.nix b/pkgs/development/python-modules/dataclasses-json/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  propagatedBuildInputs = [
> +    stringcase
> +    typing-inspect
> +    marshmallow-enum
> +  ];
> +
> +  meta = with lib; {
> +    description = "This library provides a simple API for encoding and decoding dataclasses to and from JSON.";

Same here.
