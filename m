From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.etelemetry: unbreak
Date: Thu, 23 Jul 2020 01:06:30 +0000
Message-ID: <93685.rc459165762@nixpkgs.nixlore.dev>
In-Reply-To: <93685.rc459159227@nixpkgs.nixlore.dev>
References: <93685@nixpkgs.nixlore.dev> <93685.rc459159227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93685#discussion_r459165762
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ci-py/default.nix b/pkgs/development/python-modules/ci-py/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  disabled = isPy27;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "12ax07n81vxbyayhwzi1q6x7gfmwmvrvwm1n4ii6qa6fqlp9pzj7";
> +  };
> +
> +  checkInputs = [ pytest pytestrunner pytestCheckHook ];

Thanks, I didn't realize that.  Fixed.
