From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pypolicyd-spf 2.0.2 -> spf-engine 2.9.3
Date: Mon, 21 Nov 2022 11:00:05 +0000
Message-ID: <195197.rc1027868801@nixpkgs.nixlore.dev>
In-Reply-To: <195197.rc1006261931@nixpkgs.nixlore.dev>
References: <195197@nixpkgs.nixlore.dev> <195197.rc1006261931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195197#discussion_r1027868801
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/spf-engine/default.nix b/pkgs/servers/mail/spf-engine/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "https://launchpad.net/${pname}/${majorVersion}/${version}/+download/${pname}-${version}.tar.gz";
> +    sha256 = "sha256-w0Nb+L/Os3KPApENoylxCVaCD4FvgmvpfVvwCkt2IDE=";
> +  };
> +
> +  propagatedBuildInputs = [ pyspf dnspython authres pymilter ];
> +

I don't see a test runner
