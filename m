From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usbview: init at 2.0
Date: Tue, 16 Mar 2021 08:12:28 +0000
Message-ID: <116450.rc594941765@nixpkgs.nixlore.dev>
In-Reply-To: <116450.patch.367c987fb2e5@nixpkgs.nixlore.dev>
References: <116450@nixpkgs.nixlore.dev> <116450.patch.367c987fb2e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116450#discussion_r594941765
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/usbview/default.nix b/pkgs/tools/misc/usbview/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    gtk
> +  ];
> +
> +  meta = with lib; {
> +    description = "Usb viewer for Linux";

```suggestion
    description = "USB viewer for Linux";
```
