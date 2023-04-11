From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] figma-agent: init at 0.2.7
Date: Tue, 11 Apr 2023 21:22:32 +0000
Message-ID: <225419.rc1163347851@nixpkgs.nixlore.dev>
In-Reply-To: <225419.patch.a3fecefff9aa@nixpkgs.nixlore.dev>
References: <225419@nixpkgs.nixlore.dev> <225419.patch.a3fecefff9aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225419#discussion_r1163347851
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/figma-agent/default.nix b/pkgs/applications/graphics/figma-agent/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    rev = "0.2.7";
> +    fetchSubmodules = false;
> +    sha256 = "sha256-Cq1hWNwJLBY9Bb41WFJxnr9fcygFZ8eNsn5cPXmGTyw=";
> +  };
> +
> +  cargoSha256 = "sha256-Gc94Uk/Ikxjnb541flQL7AeblgU/yS6zQ/187ZGRYco=";
> +
> +  nativeBuildInputs = [pkg-config];

```suggestion
  nativeBuildInputs = [ pkg-config ];
```
