From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qrscan: init at 0.1.9
Date: Thu, 29 Jun 2023 10:46:01 +0000
Message-ID: <240496.rc1246456529@nixpkgs.nixlore.dev>
In-Reply-To: <240496.patch.ee5bca381eb0@nixpkgs.nixlore.dev>
References: <240496@nixpkgs.nixlore.dev> <240496.patch.ee5bca381eb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240496#discussion_r1246456529
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/qrscan/default.nix b/pkgs/tools/misc/qrscan/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    "--skip=tests::test_scan_no_content"
> +    "--skip=tests::test_scan_png_file"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Scan a QR code in the terminal using the system camera or a given image";
> +    homepage = "https://github.com/sayanarijit/qrscan";
> +    license = licenses.mit;

```suggestion
    license = licenses.mit;
    broken = stdenv.isDarwin;
```
