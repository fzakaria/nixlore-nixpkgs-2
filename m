From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] contour: init at 0.1.1
Date: Fri, 25 Jun 2021 17:13:45 +0000
Message-ID: <128101.rc658918603@nixpkgs.nixlore.dev>
In-Reply-To: <128101.patch.cec16bcaa3ea@nixpkgs.nixlore.dev>
References: <128101@nixpkgs.nixlore.dev> <128101.patch.cec16bcaa3ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128101#discussion_r658918603
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/contour/default.nix b/pkgs/applications/terminal-emulators/contour/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  version = "0.1.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "christianparpart";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-P7t+M75ZWjFcGWngcbaurdit6e+pb0ILljimhYqW0NI=";
> +    fetchSubmodules = true;

```suggestion
```

there are no submodules.
