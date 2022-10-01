From: "swflint" <swflint@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add readstat and pyreadstat
Date: Sat, 01 Oct 2022 21:26:33 +0000
Message-ID: <192277.rc985146570@nixpkgs.nixlore.dev>
In-Reply-To: <192277.rc985142196@nixpkgs.nixlore.dev>
References: <192277@nixpkgs.nixlore.dev> <192277.rc985142196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192277#discussion_r985146570
X-GitHub-Login: swflint
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/readstat/default.nix b/pkgs/applications/science/math/readstat/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    owner = "WizardMac";
> +    repo = "ReadStat";
> +    rev = "v${version}";
> +    sha256 = "1r04lq45h1yn34v1mgfiqjfzyaqv4axqlby0nkandamcsqyhc7y4";
> +  };
> +
> +  nativeBuildInputs = [ pkg-config autoreconfHook ];
> +  buildInputs = [ libtool ];

I barely write C/C++...  But that makes sense.  I'm assuming gettext goes in nativeBuildInputs as well then?
