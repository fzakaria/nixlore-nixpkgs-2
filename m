From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mbrola: init at 3.3
Date: Sun, 29 Nov 2020 05:01:07 +0000
Message-ID: <93401.rc532156068@nixpkgs.nixlore.dev>
In-Reply-To: <93401.patch.5d4cb57ad10c@nixpkgs.nixlore.dev>
References: <93401@nixpkgs.nixlore.dev> <93401.patch.5d4cb57ad10c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93401#discussion_r532156068
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mbrola/default.nix b/pkgs/applications/audio/mbrola/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    rev = version;
> +    sha256 = "1w86gv6zs2cbr0731n49z8v6xxw0g8b0hzyv2iqb9mqcfh38l8zy";
> +  };
> +
> +  voices = fetchFromGitHub {
> +    owner = "numediart";
> +    repo = "MBROLA-voices";
> +    rev = "fe05a0ccef6a941207fd6aaad0b31294a1f93a51";  # using latest commit

How you do plan to update this? Maybe use a update script?
