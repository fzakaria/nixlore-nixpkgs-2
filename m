From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kodi.packages: refactor, netflix: init at 1.14.1
Date: Tue, 16 Mar 2021 12:36:55 +0000
Message-ID: <116493.rc595127926@nixpkgs.nixlore.dev>
In-Reply-To: <116493.rc594963279@nixpkgs.nixlore.dev>
References: <116493@nixpkgs.nixlore.dev> <116493.rc594963279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116493#discussion_r595127926
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi-packages/kodi-platform/default.nix b/pkgs/applications/video/kodi-packages/kodi-platform/default.nix
> @@ -0,0 +1,15 @@
> [...]
> +    owner = "xbmc";
> +    repo = pname;
> +    rev = "c8188d82678fec6b784597db69a68e74ff4986b5";
> +    sha256 = "1r3gs3c6zczmm66qcxh9mr306clwb3p7ykzb70r3jv5jqggiz199";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [ kodi libcec_platform tinyxml ];

The original author would have to speak to that. I'll track down the required information in a future PR. Will leave as is for now.
