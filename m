From: "abscondment" <abscondment@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kustomize_4: init at 4.5.7
Date: Fri, 15 Sep 2023 22:49:05 +0000
Message-ID: <255225.rc1327845216@nixpkgs.nixlore.dev>
In-Reply-To: <255225.rc1327841310@nixpkgs.nixlore.dev>
References: <255225@nixpkgs.nixlore.dev> <255225.rc1327841310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255225#discussion_r1327845216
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

I don't know. This is how the default `kustomize` and `kustomize_3` do things:

https://github.com/NixOS/nixpkgs/blob/c3297458d89dc39f5375dec39db975989ed702d0/pkgs/development/tools/kustomize/3.nix#L38

https://github.com/NixOS/nixpkgs/blob/c3297458d89dc39f5375dec39db975989ed702d0/pkgs/development/tools/kustomize/default.nix#L44

If there's a way I should change these, let me know.
