From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wambo: init at 0.3.1
Date: Sat, 18 Feb 2023 02:49:55 +0000
Message-ID: <216862.rc1110528799@nixpkgs.nixlore.dev>
In-Reply-To: <216862.patch.cd413c3abe98@nixpkgs.nixlore.dev>
References: <216862@nixpkgs.nixlore.dev> <216862.patch.cd413c3abe98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216862#discussion_r1110528799
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/wambo/default.nix b/pkgs/development/tools/wambo/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "All-in-one tool to convert decimal/bin/oct/hex and interpret bits as integers";
> +    longDescription = ''
> +      wambo is a binary that can easily shows you a numeric value in all important numeral systems
> +      (bin, hex, dec) + interprets the input as both signed and unsigned values (from i8 to i64,
> +      including f32 and f64). It also easily calculates you mibibytes to bytes, kilobytes to gibibytes,
> +       and so on..

```suggestion
       and so on.
```
