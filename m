From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isrcsubmit: init at 2.1.0
Date: Wed, 03 Mar 2021 13:56:29 +0000
Message-ID: <114971.rc586436254@nixpkgs.nixlore.dev>
In-Reply-To: <114971@nixpkgs.nixlore.dev>
References: <114971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114971#discussion_r586436254
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/isrcsubmit/default.nix b/pkgs/applications/audio/isrcsubmit/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "JonnyJD";
> +    repo = "musicbrainz-isrcsubmit";
> +    rev = "v${version}";
> +    sha256 = "1lqs4jl2xv1zxmf0xsihk9rxzx2awq87g51vd7y3cq1vhj1icxqa";
> +  };
> +
> +  propagatedBuildInputs = [ python3Packages.musicbrainzngs python3Packages.discid ];

```suggestion
  propagatedBuildInputs = with python3Packages; [ musicbrainzngs discid ];
```
