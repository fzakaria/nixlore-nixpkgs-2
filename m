From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdfstudio: init at 2021.1.1
Date: Mon, 20 Dec 2021 08:47:04 +0000
Message-ID: <151287.rc772176371@nixpkgs.nixlore.dev>
In-Reply-To: <151287.patch.edc46983fc2a@nixpkgs.nixlore.dev>
References: <151287@nixpkgs.nixlore.dev> <151287.patch.edc46983fc2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151287#discussion_r772176371
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pdfstudio/default.nix b/pkgs/applications/misc/pdfstudio/default.nix
> @@ -0,0 +1,96 @@
> [...]
> +let
> +  year = "2021";
> +  major = "1";
> +  minor = "1";
> +in stdenv.mkDerivation rec {
> +  pname = "pdfstudio";
> +  version = "${year}.${major}.${minor}";
> +  autoPatchelfIgnoreMissingDeps=true;

```suggestion
  autoPatchelfIgnoreMissingDeps = true;
```
