From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Font joypixels emoji
Date: Sun, 16 Aug 2020 20:23:52 +0000
Message-ID: <94892.rc471154187@nixpkgs.nixlore.dev>
In-Reply-To: <94892.rc467304673@nixpkgs.nixlore.dev>
References: <94892@nixpkgs.nixlore.dev> <94892.rc467304673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94892#discussion_r471154187
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/joypixels/default.nix b/pkgs/data/fonts/joypixels/default.nix
> @@ -1,24 +1,95 @@
> [...]
> +    sha256 = {
> +      x86_64-darwin = "043980g0dlp8vd4qkbx6298fwz8ns0iwbxm0f8czd9s7n2xm4npq";
> +      x86_64-linux = "1vxqsqs93g4jyp01r47lrpcm0fmib2n1vysx32ksmfxmprimb75s";
> +    }.${system} or throwSystem;
> +
> +in
> +
> +assert !acceptLicense -> throw ''

I *could* use some advice on formatting the nix expression. The error message should be formatted for 80 columns imo, but, as it is the indentation causes it to overflow when editing the expression which is a bit confusing.

Should I reformat overflowing urls using string concatenation?
