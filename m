From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-synapse-rest-password-provider: init at unstable-2020-08-02, matrix-synapse-ldap3, matrix-synapse-pam: Add metadata
Date: Tue, 19 Jan 2021 20:00:37 +0000
Message-ID: <110004.rc560449005@nixpkgs.nixlore.dev>
In-Reply-To: <110004.rc560438886@nixpkgs.nixlore.dev>
References: <110004@nixpkgs.nixlore.dev> <110004.rc560438886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110004#discussion_r560449005
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-synapse/plugins/rest-password-provider.nix b/pkgs/servers/matrix-synapse/plugins/rest-password-provider.nix
> @@ -0,0 +1,13 @@
> [...]
> +  version = "unstable-2020-08-02";
> +
> +  src = fetchFromGitHub {
> +    owner = "ma1uta";
> +    repo = pname;
> +    rev = "c782c84aeab1872e73b6c29aadb99d3852e26bbd";
> +    sha256 = "0v9900d6919yq05s08ihrc8jclpaixfm8mwi60vhxalmddgwlhjy";
> +  };

sorry. Maybe? The other plugins don't have meta information either. So I assumed it's not supposed to be there
