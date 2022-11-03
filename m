From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Fix licenses in various packages
Date: Thu, 03 Nov 2022 12:49:32 +0000
Message-ID: <199244.rc1012854667@nixpkgs.nixlore.dev>
In-Reply-To: <199244.rc1012813569@nixpkgs.nixlore.dev>
References: <199244@nixpkgs.nixlore.dev> <199244.rc1012813569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199244#discussion_r1012854667
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -109,6 +109,11 @@ in mkLicense lset) ({
>      fullName = "Apache License 2.0";
>    };
>  
> +  bitstreamVera = {
> +    spdxId = "Bitstream-Vera";
> +    fullName = "Bitstream Vera Font License";
> +  };

Maybe a bit of an edge case but to me, this sounds like it the sources and the build product is still free and redistributable. Keep in mind that this licenses applies to fonts, which we usually do not patch and thus nixpgks/the binary cache does not modify the sources or the final product (unlike with binaries).

```
The Font Software may be modified, altered, or added to, and in
particular the designs of glyphs or characters in the Fonts may be
modified and additional glyphs or characters may be added to the
Fonts, only if the fonts are renamed to names not containing either
the words "Bitstream" or the word "Vera".
```
