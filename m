From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dart-sass: init at 1.62.1
Date: Thu, 04 May 2023 01:24:19 +0000
Message-ID: <229518.rc1184451803@nixpkgs.nixlore.dev>
In-Reply-To: <229518.rc1184298444@nixpkgs.nixlore.dev>
References: <229518@nixpkgs.nixlore.dev> <229518.rc1184298444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229518#discussion_r1184451803
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/dart-sass/default.nix b/pkgs/development/tools/misc/dart-sass/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  version = "1.62.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "sass";
> +    repo = pname;
> +    rev = "refs/tags/${finalAttrs.version}";
> +    hash = "sha256-U6enz8yJcc4Wf8m54eYIAnVg/jsGi247Wy8lp1r1wg4=";
> +  };

Hmmmmm good point, I haven't thought of that. Yeah that is better indeed, I think.
