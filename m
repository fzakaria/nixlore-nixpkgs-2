From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dual-function-keys: init at 1.1.0
Date: Thu, 26 Nov 2020 20:03:44 +0000
Message-ID: <94097.rc531208961@nixpkgs.nixlore.dev>
In-Reply-To: <94097.patch.ea7e4b3486be@nixpkgs.nixlore.dev>
References: <94097@nixpkgs.nixlore.dev> <94097.patch.ea7e4b3486be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94097#discussion_r531208961
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/interception-tools/dual-function-keys.nix b/pkgs/tools/inputmethods/interception-tools/dual-function-keys.nix
> @@ -0,0 +1,33 @@
> [...]
> +  src = fetchFromGitLab {
> +    owner = "interception/linux/plugins";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "07hksca4g7v4zsvhmhc9j725j3n63fzrkx9sb4a0wrd7rwgr25rz";
> +  };
> +
> +  nativeBuildInputs = [ pkgconfig ];

```suggestion
  nativeBuildInputs = [ pkg-config ];
```
