From: "yanganto" <yanganto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hime: unstable-2020-06-27 -> 0.9.11
Date: Sun, 06 Jun 2021 02:07:45 +0000
Message-ID: <125888.rc646060430@nixpkgs.nixlore.dev>
In-Reply-To: <125888.rc646057758@nixpkgs.nixlore.dev>
References: <125888@nixpkgs.nixlore.dev> <125888.rc646057758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125888#discussion_r646060430
X-GitHub-Login: yanganto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/hime/default.nix b/pkgs/tools/inputmethods/hime/default.nix
> @@ -1,27 +1,44 @@
> [...]
> +, qt5
> +, libXtst
> +, lib
> +, libchewing
> +, unixtools
> +, anthy
> +, enableChewing ? true
> +, enableAnthy ? true

Thanks for reviewing this, and provide me the suggestion.

Chewing only used in Taiwan, and Anthy is for Japan.

Because the setting panel of the program does not hide the setting for Chewing and Anthy even there are disabled, so it is good to make these options are opt-in.  

Generally, there is big combination tables for the Asia input methods, such that people who really care about what they install, may want to disable the options.

It is both good for me to remove or keep these options, because I use Array most and Chewing a little and do not care about the storage of tables in my laptop.
