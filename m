From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aliza: update source URL
Date: Thu, 10 Jun 2021 18:29:43 +0000
Message-ID: <126512.rc649426819@nixpkgs.nixlore.dev>
In-Reply-To: <126512.patch.e4da730b59bc@nixpkgs.nixlore.dev>
References: <126512@nixpkgs.nixlore.dev> <126512.patch.e4da730b59bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126512#discussion_r649426819
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/medicine/aliza/default.nix b/pkgs/applications/science/medicine/aliza/default.nix
> @@ -7,7 +7,7 @@ stdenv.mkDerivation {
>    src = fetchurl {
>      # See https://www.aliza-dicom-viewer.com/download
>      urls = [
> -      "https://drive.google.com/uc?export=download&id=1-AXa3tjy_onecW2k7ftjAQl0KGTb0B1Y"
> +      "https://www.dropbox.com/s/py0w8kqg3xjvmac/aliza-1.98.57-2.x86_64.rpm?raw=1"

```suggestion
      "https://drive.google.com/u/0/uc?export=download&confirm=8nbl&id=1-AXa3tjy_onecW2k7ftjAQl0KGTb0B1Y"
      "https://www.dropbox.com/s/py0w8kqg3xjvmac/aliza-1.98.57-2.x86_64.rpm?raw=1"
```

Does that work?
