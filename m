From: "abscondment" <abscondment@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kustomize_4: init at 4.5.7
Date: Wed, 20 Sep 2023 21:40:05 +0000
Message-ID: <255225.rc1332212133@nixpkgs.nixlore.dev>
In-Reply-To: <255225.rc1327841310@nixpkgs.nixlore.dev>
References: <255225@nixpkgs.nixlore.dev> <255225.rc1327841310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255225#discussion_r1332212133
X-GitHub-Login: abscondment
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kustomize/4.nix b/pkgs/development/tools/kustomize/4.nix
> @@ -0,0 +1,48 @@
> [...]
> +    longDescription = ''
> +      kustomize lets you customize raw, template-free YAML files for
> +      multiple purposes, leaving the original YAML untouched and usable
> +      as is.
> +    '';
> +    homepage = "https://github.com/kubernetes-sigs/kustomize";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ carlosdagos vdemeester periklis zaninime Chili-Man saschagrunert ];

@carlosdagos, @vdemeester, @periklis, @zaninime, @Chili-Man, @saschagrunert: do any of you want to be removed from this new kustomize package?

@AndersonTorres is it appropriate to just start with me, and add folks back later? I don't want to _remove_ anyone who is expecting to listed here, but I'm gathering we view each of these packages as having their own set of maintainers.
