From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mgmt, nex: init at unstable
Date: Tue, 01 Nov 2022 22:33:45 +0000
Message-ID: <198963.rc1010963769@nixpkgs.nixlore.dev>
In-Reply-To: <198963.patch.bb0323856c99@nixpkgs.nixlore.dev>
References: <198963@nixpkgs.nixlore.dev> <198963.patch.bb0323856c99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198963#discussion_r1010963769
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/system/mgmt/default.nix b/pkgs/applications/system/mgmt/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +  src = fetchFromGitHub {
> +    inherit rev;
> +    owner = "purpleidea";
> +    repo = pname;
> +    hash = "sha256-jurZvEtiaTjWeDkmCJDIFlTzR5EVglfoDxkFgOilo8s=";
> +  };
> +
> +  preBuild = ''

```suggestion
  postPatch = ''
```
