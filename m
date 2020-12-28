From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] checkov: init at 1.0.674
Date: Mon, 28 Dec 2020 14:53:12 +0000
Message-ID: <107028.rc549375030@nixpkgs.nixlore.dev>
In-Reply-To: <107028.rc548921338@nixpkgs.nixlore.dev>
References: <107028@nixpkgs.nixlore.dev> <107028.rc548921338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107028#discussion_r549375030
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deep_merge/default.nix b/pkgs/development/python-modules/deep_merge/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    sha256 = "tUQV+Qk0xC4zQRTihky01OczWzStOW41rYYQyWBlpH4=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    nose
> +  ];
> +
> +  doCheck = false;

Hum, that does not look like a spurious failure. Can you open an issue upstream to ensure that it's not nixpkgs-specific?
