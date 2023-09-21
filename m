From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kustomize_4: init at 4.5.7
Date: Thu, 21 Sep 2023 07:15:33 +0000
Message-ID: <255225.rc1332582771@nixpkgs.nixlore.dev>
In-Reply-To: <255225.rc1327841310@nixpkgs.nixlore.dev>
References: <255225@nixpkgs.nixlore.dev> <255225.rc1327841310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255225#discussion_r1332582771
X-GitHub-Login: saschagrunert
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

If it's intentional to have diverging sets of maintainers for the versions then I'm happy to drop off the list.
