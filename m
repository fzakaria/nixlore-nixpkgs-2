From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] texlive.combine: improve creation of language files
Date: Sat, 03 Jul 2021 07:46:51 +0000
Message-ID: <127489.rc663332878@nixpkgs.nixlore.dev>
In-Reply-To: <127489.patch.6a431bbd83ff@nixpkgs.nixlore.dev>
References: <127489@nixpkgs.nixlore.dev> <127489.patch.6a431bbd83ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127489#discussion_r663332878
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
> @@ -164,7 +165,8 @@ let
>  
>        passthru = {
>          inherit pname tlType version;

```suggestion
        inherit pname tlType version;
        hasHyphens = attrs.hasHyphens or false;
```
