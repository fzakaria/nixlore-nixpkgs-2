From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_coconut:_1.4.3_=E2=86=92_1.5.0?=
Date: Mon, 18 Oct 2021 00:12:45 +0000
Message-ID: <141783.rc730501236@nixpkgs.nixlore.dev>
In-Reply-To: <141783.rc730497776@nixpkgs.nixlore.dev>
References: <141783@nixpkgs.nixlore.dev> <141783.rc730497776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141783#discussion_r730501236
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/coconut/fixpath.patch b/pkgs/development/python-modules/coconut/fixpath.patch
> @@ -0,0 +1,13 @@
> [...]
> +--- a/coconut/kernel_installer.py
> ++++ b/coconut/kernel_installer.py
> +@@ -59,7 +59,7 @@ def install_custom_kernel(executable=None):
> +     """Force install the custom kernel."""
> +     make_custom_kernel(executable)
> +     kernel_source = os.path.join(icoconut_custom_kernel_dir, "kernel.json")
> +-    kernel_dest = fixpath(os.path.join(sys.exec_prefix, icoconut_custom_kernel_install_loc))
> ++    kernel_dest = fixpath(icoconut_custom_kernel_install_loc)

Amended, thanks for the review.
