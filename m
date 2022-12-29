From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_fxload:_updated_to_newer_version_from_libusb1?= =?utf-8?q?=E2=80=99s_examples?=
Date: Thu, 29 Dec 2022 18:52:22 +0000
Message-ID: <208253.rc1059104901@nixpkgs.nixlore.dev>
In-Reply-To: <208253.patch.e13ee020d262@nixpkgs.nixlore.dev>
References: <208253@nixpkgs.nixlore.dev> <208253.patch.e13ee020d262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208253#discussion_r1059104901
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/fxload/default.nix b/pkgs/os-specific/linux/fxload/default.nix
> @@ -1,37 +1,30 @@
> [...]
>    '';
>  
>    meta = with lib; {
> -    homepage = "http://linux-hotplug.sourceforge.net/?selected=usb";
> -    description = "Tool to upload firmware to Cypress EZ-USB microcontrollers";
> +    homepage = "https://github.com/libusb/libusb/blob/master/examples/fxload.c";
> +    description = "Tool to upload firmware to into an21, fx, fx2, fx2lp and fx3 ez-usb devices";
>      license = licenses.gpl2;

```suggestion
    license = licenses.gpl2Only;
```
