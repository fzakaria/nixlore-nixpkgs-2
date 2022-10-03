From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add readstat and pyreadstat
Date: Mon, 03 Oct 2022 19:38:01 +0000
Message-ID: <192277.rc986153569@nixpkgs.nixlore.dev>
In-Reply-To: <192277.patch.35d5dd798958@nixpkgs.nixlore.dev>
References: <192277@nixpkgs.nixlore.dev> <192277.patch.35d5dd798958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192277#discussion_r986153569
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/readstat/default.nix b/pkgs/applications/science/math/readstat/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "WizardMac";
> +    repo = "ReadStat";
> +    rev = "v${version}";
> +    sha256 = "1r04lq45h1yn34v1mgfiqjfzyaqv4axqlby0nkandamcsqyhc7y4";
> +  };
> +
> +  nativeBuildInputs = [ pkg-config autoreconfHook libtool gettext ];

```suggestion
  nativeBuildInputs = [ pkg-config autoreconfHook ];
```
Those are already included in autoreconfHook
