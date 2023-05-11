From: "jleightcap" <jleightcap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.crc: init at 4.2.0
Date: Thu, 11 May 2023 00:29:58 +0000
Message-ID: <231156.rc1190498274@nixpkgs.nixlore.dev>
In-Reply-To: <231156.rc1190487264@nixpkgs.nixlore.dev>
References: <231156@nixpkgs.nixlore.dev> <231156.rc1190487264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231156#discussion_r1190498274
X-GitHub-Login: jleightcap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/crc/default.nix b/pkgs/development/python-modules/crc/default.nix
> @@ -0,0 +1,17 @@
> [...]
> +    inherit pname version;
> +    hash = "sha256-W1ElEk1127TSXsEHvaU/32zapdY8dH82CWdBNY9r2j4=";
> +  };
> +
> +  meta = with lib; {
> +    description = "Python module for calculating and verifying predefined & custom CRC's";
> +    homepage = "https://nicoretti.github.io/crc/";
> +    license = licenses.bsd2;

Thanks, I should have double checked `CONTRIBUTING.md` (oops). This is my first package addition to nixpkgs so I can't immediately volunteer myself here -- I've opened a draft PR to add myself as a maintainer: https://github.com/NixOS/nixpkgs/pull/231192. Let me know if that works, and thanks for the review :slightly_smiling_face:
