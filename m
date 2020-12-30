From: "anhdle14" <anhdle14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] checkov: init at 1.0.674
Date: Wed, 30 Dec 2020 11:17:47 +0000
Message-ID: <107028.rc550157506@nixpkgs.nixlore.dev>
In-Reply-To: <107028.rc548921338@nixpkgs.nixlore.dev>
References: <107028@nixpkgs.nixlore.dev> <107028.rc548921338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107028#discussion_r550157506
X-GitHub-Login: anhdle14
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

That is a 3 years old repo... But I will try.
