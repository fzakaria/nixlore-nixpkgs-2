From: "joachimschmidt557" <joachimschmidt557@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyvows: init at 3.0.0
Date: Thu, 13 Feb 2025 11:26:03 +0000
Message-ID: <192081.rc1954324502@nixpkgs.nixlore.dev>
In-Reply-To: <192081.rc976182434@nixpkgs.nixlore.dev>
References: <192081@nixpkgs.nixlore.dev> <192081.rc976182434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192081#discussion_r1954324502
X-GitHub-Login: joachimschmidt557
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyvows/default.nix b/pkgs/development/python-modules/pyvows/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    sha256 = "sha256-2+4umWLNkbFlCpfFwX0FA2N0zOZhst/YM4ozBfXoaMI=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    gevent
> +    preggy
> +  ];
> +

I added the custom check command (as per my last comment)
