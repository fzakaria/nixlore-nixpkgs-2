From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] yarn2nix: use sha512 by default
Date: Thu, 09 Dec 2021 14:06:51 +0000
Message-ID: <149834.rc765820997@nixpkgs.nixlore.dev>
In-Reply-To: <149834.patch.d470626d94e9@nixpkgs.nixlore.dev>
References: <149834@nixpkgs.nixlore.dev> <149834.patch.d470626d94e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149834#discussion_r765820997
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/uivonim/yarn.nix b/pkgs/applications/editors/uivonim/yarn.nix
> @@ -6,5719 +6,5719 @@
> [...]
> +        sha512 = "Iq25XBt6zD5npPhlLVXGFN3/gyR2/qODcKNNyTMd4vbm39HUaOiAM4PMq0eMVC/Tkxz+Zjdsc55g9yyz+Yq00Q==";
>        };
>      }
>      {
>        name = "to_regex_range___to_regex_range_2.1.1.tgz";
>        path = fetchurl {
>          name = "to_regex_range___to_regex_range_2.1.1.tgz";
>          url  = "https://registry.yarnpkg.com/to-regex-range/-/to-regex-range-2.

Example of sha1
