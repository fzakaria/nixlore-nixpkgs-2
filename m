From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nitrokey-app2: init at 2.0.1
Date: Tue, 11 Jul 2023 15:11:25 +0000
Message-ID: <239052.rc1259887995@nixpkgs.nixlore.dev>
In-Reply-To: <239052.patch.db1c2446f84f@nixpkgs.nixlore.dev>
References: <239052@nixpkgs.nixlore.dev> <239052.patch.db1c2446f84f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239052#discussion_r1259887995
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/nitrokey-app2/pyqt5-stubs.nix b/pkgs/tools/security/nitrokey-app2/pyqt5-stubs.nix
> @@ -0,0 +1,60 @@
> [...]
> +  version = "5.15.6.0";
> +  format = "setuptools";
> +
> +  disabled = pythonOlder "3.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "python-qt-tools";
> +    repo = "PyQt5-stubs";

This is not specific to nitrokey, right? So we should move it to python-modules/pythonPackages
