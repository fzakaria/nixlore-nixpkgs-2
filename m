From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] processing: 3 -> 4
Date: Mon, 15 Nov 2021 01:56:58 +0000
Message-ID: <145778.rc748958477@nixpkgs.nixlore.dev>
In-Reply-To: <145778.patch.2bfce4781795@nixpkgs.nixlore.dev>
References: <145778@nixpkgs.nixlore.dev> <145778.patch.2bfce4781795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145778#discussion_r748958477
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/processing/default.nix b/pkgs/applications/graphics/processing/default.nix
> @@ -1,73 +1,91 @@
> [...]
> +
> +  gluon = fetchurl {
> +    name = "javafx-16-sdk-linux.zip";
> +    url = "https://gluonhq.com/download/javafx-16-sdk-linux";
> +    sha256 = "W9Q5LQ0tak3cEr7fjZEtSvF/hiLwVg2+AoH1bE+e0Uw=";
> +  };
> +
> +  batik = fetchurl {

Use `batik` from nixpkgs instead here as well
