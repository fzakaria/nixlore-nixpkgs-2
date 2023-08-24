From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qcard: init at 0.7.1
Date: Thu, 24 Aug 2023 01:36:25 +0000
Message-ID: <251061.rc1303693181@nixpkgs.nixlore.dev>
In-Reply-To: <251061.patch.ac569fc83554@nixpkgs.nixlore.dev>
References: <251061@nixpkgs.nixlore.dev> <251061.patch.ac569fc83554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251061#discussion_r1303693181
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/qcard/default.nix b/pkgs/tools/networking/qcard/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    mkdir -p $out/share/qcard
> +    cp config-sample.json $out/share/qcard/
> +  '';
> +
> +  meta = {
> +    description = "CLI addressbook application for CardDAV servers written in Go";
> +    homepage = "https://git.sr.ht/~psic4t/qcard";
> +    license = lib.licenses.gpl3;

```suggestion
    license = lib.licenses.gpl3Plus;
```
