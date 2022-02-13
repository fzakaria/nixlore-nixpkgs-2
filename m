From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] epgstation: 1.7.5 -> 2.6.20
Date: Sun, 13 Feb 2022 18:40:12 +0000
Message-ID: <159865.rc805398545@nixpkgs.nixlore.dev>
In-Reply-To: <159865@nixpkgs.nixlore.dev>
References: <159865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159865#discussion_r805398545
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.editorconfig b/.editorconfig
> @@ -61,6 +61,9 @@ trim_trailing_whitespace = unset
>  [nixos/modules/services/networking/ircd-hybrid/*.{conf,in}]
>  trim_trailing_whitespace = unset
>  
> +[nixos/modules/services/video/epgstation/streaming.json]
> +insert_final_newline = unset

Why can't the file have a final newline? Adding a permanent exclusion here should only be a last resort.

Most of the files listed in `.editorconfig` are basically just TODOs that haven't been fixed yet.
