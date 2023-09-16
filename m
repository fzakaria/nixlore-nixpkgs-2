From: "abscondment" <abscondment@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kustomize_4: init at 4.5.7
Date: Sat, 16 Sep 2023 19:52:39 +0000
Message-ID: <255225.rc1328002984@nixpkgs.nixlore.dev>
In-Reply-To: <255225.rc1327841310@nixpkgs.nixlore.dev>
References: <255225@nixpkgs.nixlore.dev> <255225.rc1327841310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255225#discussion_r1328002984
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

@AndersonTorres Please clarify if I should change anything here. This is my first contribution, so I need guidance.
