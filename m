From: "necessarily-equal" <necessarily-equal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unvanquished: init at 0.52.0
Date: Sat, 22 May 2021 19:20:31 +0000
Message-ID: <118921.c846452372@nixpkgs.nixlore.dev>
In-Reply-To: <118921@nixpkgs.nixlore.dev>
References: <118921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118921#issuecomment-846452372
X-GitHub-Login: necessarily-equal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did we conclude that it was based on an observation at the time of the 
evaluation the PR, that is no longer accruate?

On Sat, 22 May, 2021 at 11:30, davidak ***@***.***> wrote:
> @davidak commented on this pull request.
> 
> In pkgs/games/unvanquished/default.nix:
> 
> > +
> +    mkdir -p $out/share/applications
> +
> +    for d in dist/icons/*; do
> +      install -Dm0644 -t $out/usr/share/icons/hicolor/$(basename 
> $d)/apps/ $d/unvanquished.png
> +    done
> +
> +    runHook postInstall
> +  '';
> +  meta = {
> +    platform = "x86_64-linux";
> +    homepage = https://unvanquished.net/;
> +    downloadPage = https://unvanquished.net/download/;
> +    description = "A fast paced, first person strategy game";
> +    maintainers = with lib.maintainers; [ afontain ];
> +    license = with lib.licenses; [ mit gpl3Only zlib cc-by-sa-25 ];
> i still get this issue. i don't remember what we concluded about it
> 
> derivation 'unvanquished-0.52.0' has invalid meta attribute 'license'
> 
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub, or unsubscribe.
>
