From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klingon-piqad-hasta: Init at 203
Date: Sat, 03 Dec 2022 07:13:43 +0000
Message-ID: <151390.rc1038742387@nixpkgs.nixlore.dev>
In-Reply-To: <151390.patch.bec4311052d7@nixpkgs.nixlore.dev>
References: <151390@nixpkgs.nixlore.dev> <151390.patch.bec4311052d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151390#discussion_r1038742387
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/klingon-piqad-hasta/default.nix b/pkgs/data/fonts/klingon-piqad-hasta/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  url = "https://www.evertype.com/fonts/tlh/${pname}.zip";
> +
> +  sha256 = "1f6l2dpha4kpm2fdw6b5lpzsjpzgvzw8sjh1qygir68rin99h4ac";
> +
> +  meta = with lib; {
> +    description =
> +      "Klingon pIqaD HaSta ‘viewscreen writing’ is a standard Klingon typeface";

do not duplicate pname in description:
```suggestion
    description =
      "A standard Klingon typeface";
```
