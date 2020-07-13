From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pygogo: init at 0.13.2
Date: Mon, 13 Jul 2020 12:54:08 +0000
Message-ID: <91981.rc453627513@nixpkgs.nixlore.dev>
In-Reply-To: <91981.patch.3f764fa604c3@nixpkgs.nixlore.dev>
References: <91981@nixpkgs.nixlore.dev> <91981.patch.3f764fa604c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91981#discussion_r453627513
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygogo/default.nix b/pkgs/development/python-modules/pygogo/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "reubano";
> +    repo = "pygogo";
> +    rev = "v${version}";
> +    sha256 = "19rdf4sjrm5lp1vq1bki21a9lrkzz8sgrfwgjdkq4sgy90hn1jn9";
> +  };
> +
> +  buildInputs = [ pkutils ];

```suggestion
  nativeBuildInputs = [ pkutils ];
```
