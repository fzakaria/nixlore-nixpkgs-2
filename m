From: "sagikazarmark" <sagikazarmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argocd-autopilot: init at 0.2.30
Date: Wed, 23 Mar 2022 11:34:49 +0000
Message-ID: <147388.rc833155526@nixpkgs.nixlore.dev>
In-Reply-To: <147388.rc832752503@nixpkgs.nixlore.dev>
References: <147388@nixpkgs.nixlore.dev> <147388.rc832752503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147388#discussion_r833155526
X-GitHub-Login: sagikazarmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/argocd-autopilot/default.nix b/pkgs/applications/networking/cluster/argocd-autopilot/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  version = "0.3.0";
> +  tag = "v${version}";
> +  commit = "c8d17bef976649e4dc2428c14c39e30a0f846552";
> +
> +  src = fetchFromGitHub {
> +    owner = "argoproj-labs";
> +    repo = "argocd-autopilot";
> +    rev = "${tag}";

This removes the commit and adds an extra semi-colon at the end of rev.

I'm going to make these changes manually, but @bryanasdev000 asked me to add back the commit. So what should it be?
