From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mcomix3: init at 20201123
Date: Wed, 25 Nov 2020 21:32:15 +0000
Message-ID: <104908.rc530652779@nixpkgs.nixlore.dev>
In-Reply-To: <104908.rc530650976@nixpkgs.nixlore.dev>
References: <104908@nixpkgs.nixlore.dev> <104908.rc530650976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104908#discussion_r530652779
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/mcomix3/default.nix b/pkgs/applications/graphics/mcomix3/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +  checkPhase = ''
> +    $out/bin/comicthump --help > /dev/null
> +    $out/bin/${pname} --help > /dev/null
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Comic book reader and image viewer; python3 fork of mcomix";
> +    longDescription = "User-friendly, customizable image viewer, specifically designed to handle comic books and manga supporting a variety of container formats (including CBR, CBZ, CB7, CBT, LHA and PDF)";

```suggestion
    longDescription = ''
      User-friendly, customizable image viewer, specifically designed to handle
      comic books and manga supporting a variety of container formats
      (including CBR, CBZ, CB7, CBT, LHA and PDF)
    '';
```
