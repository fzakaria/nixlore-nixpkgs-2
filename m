From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linja-sike: init at 5.0
Date: Mon, 31 Oct 2022 20:00:10 +0000
Message-ID: <194819.rc1009812521@nixpkgs.nixlore.dev>
In-Reply-To: <194819.patch.fa25dcb6d815@nixpkgs.nixlore.dev>
References: <194819@nixpkgs.nixlore.dev> <194819.patch.fa25dcb6d815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194819#discussion_r1009812521
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/linja-sike/default.nix b/pkgs/data/fonts/linja-sike/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  postFetch = ''
> +    install -D $downloadedFile $out/share/fonts/opentype/${pname}.otf
> +  '';
> +
> +  sha256 = "sha256-9icWIQyGYVwXxC0O7EYQtioLJ1oakhsgB6TWQ5xUJxA=";
> +
> +  meta = with lib; {
> +    description = "an extensive sitelen pona font by lipamanka";

```suggestion
    description = "An extensive sitelen pona font by lipamanka";
```
