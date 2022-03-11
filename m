From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argocd-autopilot: init at 0.2.30
Date: Fri, 11 Mar 2022 02:27:04 +0000
Message-ID: <147388.rc824336860@nixpkgs.nixlore.dev>
In-Reply-To: <147388.patch.ed6c2f9d8489@nixpkgs.nixlore.dev>
References: <147388@nixpkgs.nixlore.dev> <147388.patch.ed6c2f9d8489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147388#discussion_r824336860
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/argocd-autopilot/default.nix b/pkgs/applications/networking/cluster/argocd-autopilot/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "argoproj-labs";
> +    repo = "argocd-autopilot";
> +    rev = "v${version}";
> +    sha256 = "sha256-UKVAitxhBXbVEwiEC9NTQNwZQlZAYUMpd8Po7XLf2UU=";
> +  };
> +
> +  vendorSha256 = "sha256-i4fBfQugkXdynLxjXSEj9mErrJ0LeUJ/dipcV5HoWxg=";

Hmm I think the correct sha is `sha256-0bWmmZ0eGLHRzkNU75qg7GS3XfsR7p84IBNluEtk8Es=` (local built). Other than that, everything seems OK.

- https://github.com/NixOS/nixpkgs/pull/147388/checks?check_run_id=5496113280
