From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] serial-unit-testing: init at 0.2.4
Date: Fri, 29 Sep 2023 18:47:59 +0000
Message-ID: <257083.rc1341698354@nixpkgs.nixlore.dev>
In-Reply-To: <257083.patch.9d3b77c43d70@nixpkgs.nixlore.dev>
References: <257083@nixpkgs.nixlore.dev> <257083.patch.9d3b77c43d70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257083#discussion_r1341698354
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/serial-unit-testing/package.nix b/pkgs/by-name/se/serial-unit-testing/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    udev
> +  ];
> +
> +  # tests require a serial port
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Automate testing of serial communication with any serial port device.";

```suggestion
    description = "Automate testing of serial communication with any serial port device";
```
See https://nixos.org/manual/nixpkgs/stable/#var-meta-description
