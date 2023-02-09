From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.dash-bootstrap-components: init at version 1.3.0
Date: Thu, 09 Feb 2023 21:12:35 +0000
Message-ID: <210068.rc1102029307@nixpkgs.nixlore.dev>
In-Reply-To: <210068.patch.d43bfac67c2d@nixpkgs.nixlore.dev>
References: <210068@nixpkgs.nixlore.dev> <210068.patch.d43bfac67c2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210068#discussion_r1102029307
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dash-bootstrap-components/default.nix b/pkgs/development/python-modules/dash-bootstrap-components/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    pname = "dash-bootstrap-components";
> +    inherit version;
> +    sha256 = "sha256-8S8pn9yRlDxw15UElJNlpiL9nKWihLU1lC31zEecE1Q=";
> +  };
> +
> +  propagatedBuildInputs = [ dash ];
> +
> +  # No tests in archive

Please fetch from github, so we can run the tests https://github.com/facultyai/dash-bootstrap-components/tree/main/tests
