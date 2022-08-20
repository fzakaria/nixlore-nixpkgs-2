From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] PyQt6: init at 6.4.0
Date: Sat, 20 Aug 2022 22:27:53 +0000
Message-ID: <186689.rc950749641@nixpkgs.nixlore.dev>
In-Reply-To: <186689.patch.1824a128a150@nixpkgs.nixlore.dev>
References: <186689@nixpkgs.nixlore.dev> <186689.patch.1824a128a150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186689#discussion_r950749641
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyqt/pyqt6-sip.nix b/pkgs/development/python-modules/pyqt/pyqt6-sip.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  # There is no test code and the check phase fails with:
> +  # > error: could not create 'PyQt5/sip.cpython-38-x86_64-linux-gnu.so': No such file or directory
> +  doCheck = false;
> +  pythonImportsCheck = ["PyQt6.sip"];
> +
> +  meta = with lib; {
> +    description = "Python bindings for Qt5";

```suggestion
    description = "Python bindings for Qt6";
```
