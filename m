From: "sayanarijit" <sayanarijit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qrscan: init at 0.1.9
Date: Thu, 29 Jun 2023 11:07:50 +0000
Message-ID: <240496.rc1246475548@nixpkgs.nixlore.dev>
In-Reply-To: <240496.rc1246456529@nixpkgs.nixlore.dev>
References: <240496@nixpkgs.nixlore.dev> <240496.rc1246456529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240496#discussion_r1246475548
X-GitHub-Login: sayanarijit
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

Added...
