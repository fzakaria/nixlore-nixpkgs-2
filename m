From: "abscondment" <abscondment@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kustomize_4: init at 4.5.7
Date: Sat, 16 Sep 2023 19:51:42 +0000
Message-ID: <255225.rc1328002907@nixpkgs.nixlore.dev>
In-Reply-To: <255225.rc1327842824@nixpkgs.nixlore.dev>
References: <255225@nixpkgs.nixlore.dev> <255225.rc1327842824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255225#discussion_r1328002907
X-GitHub-Login: abscondment
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kustomize/4.nix b/pkgs/development/tools/kustomize/4.nix
> @@ -0,0 +1,48 @@
> [...]
> +  ldflags = let t = "sigs.k8s.io/kustomize/api/provenance"; in
> +    [
> +      "-s"
> +      "-X ${t}.version=${version}"
> +      "-X ${t}.gitCommit=${rev}"
> +    ];
> +
> +  src = fetchFromGitHub {

@AndersonTorres I think I've fixed the ordering in my addition.
