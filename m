From: "rople380" <rople380@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bit: init at 0.5.11
Date: Tue, 13 Oct 2020 07:04:33 +0000
Message-ID: <100340.rc503712320@nixpkgs.nixlore.dev>
In-Reply-To: <100340.rc503412773@nixpkgs.nixlore.dev>
References: <100340@nixpkgs.nixlore.dev> <100340.rc503412773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100340#discussion_r503712320
X-GitHub-Login: rople380
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/bit/default.nix b/pkgs/applications/version-management/bit/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "chriswalz";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "1rdi6wsr5w64gvqkdysxrxfjxi3xbwigy3sk8wsx9zp4fql9xnw1";
> +  };
> +
> +  subPackages = [ "." ];

Maybe not, pulled from another example, squashes a branch testing bug.
