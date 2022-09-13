From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] restish: init at 0.14.0
Date: Tue, 13 Sep 2022 17:36:48 +0000
Message-ID: <191094.rc969909757@nixpkgs.nixlore.dev>
In-Reply-To: <191094.rc969902522@nixpkgs.nixlore.dev>
References: <191094@nixpkgs.nixlore.dev> <191094.rc969902522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191094#discussion_r969909757
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/restish/default.nix b/pkgs/applications/misc/restish/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchFromGitHub {
> +    rev = "v${version}";
> +    owner = "danielgtaylor";
> +    repo = pname;
> +    sha256 = "sha256-AzZwu9NjRRxBu4RCa8Pzi4yg6g1SIiE8V1VC2SqLiKk=";
> +  };
> +
> +  vendorSha256 = "sha256-NT928HSXWbxeyT4uunKKTjIsIAGTQtZUFh26WA/wH8Q=";

Yes, but nice to use for new definitions, I think.
