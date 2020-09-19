From: "MMesch" <MMesch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] add nodePackages vega-cli and vega-lite
Date: Sat, 19 Sep 2020 14:51:00 +0000
Message-ID: <97908.c695226818@nixpkgs.nixlore.dev>
In-Reply-To: <97908@nixpkgs.nixlore.dev>
References: <97908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97908#issuecomment-695226818
X-GitHub-Login: MMesch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah s... I forgot that one. Unfortunately I can't do it until tomorrow. If
you have the time to amend this and merge go ahead, otherwise it has to
wait.

Thabks for the help and sorry for all the work :( I tried to use nixfmt on
this but it changes a lot of other things.

Doron Behar <notifications@github.com> schrieb am Sa., 19. Sep. 2020, 16:34:

> *@doronbehar* commented on this pull request.
> ------------------------------
>
> In pkgs/development/node-packages/default.nix
> <https://github.com/NixOS/nixpkgs/pull/97908#discussion_r491457458>:
>
> > +        substituteInPlace $out/lib/node_modules/vega-lite/bin/vl2pdf \
>
> +          --replace "npx -p vega vg2pdf"  "${self.vega-cli}/bin/vg2pdf"
>
> +        substituteInPlace $out/lib/node_modules/vega-lite/bin/vl2svg \
>
> +          --replace "npx -p vega vg2svg"  "${self.vega-cli}/bin/vg2svg"
>
> +        substituteInPlace $out/lib/node_modules/vega-lite/bin/vl2png \
>
> +          --replace "npx -p vega vg2png"  "${self.vega-cli}/bin/vg2png"
>
> +    '';
>
>
> ⬇️ Suggested change
>
> -        substituteInPlace $out/lib/node_modules/vega-lite/bin/vl2pdf \
>
> -          --replace "npx -p vega vg2pdf"  "${self.vega-cli}/bin/vg2pdf"
>
> -        substituteInPlace $out/lib/node_modules/vega-lite/bin/vl2svg \
>
> -          --replace "npx -p vega vg2svg"  "${self.vega-cli}/bin/vg2svg"
>
> -        substituteInPlace $out/lib/node_modules/vega-lite/bin/vl2png \
>
> -          --replace "npx -p vega vg2png"  "${self.vega-cli}/bin/vg2png"
>
> -    '';
>
> +          substituteInPlace $out/lib/node_modules/vega-lite/bin/vl2pdf \
>
> +            --replace "npx -p vega vg2pdf"  "${self.vega-cli}/bin/vg2pdf"
>
> +          substituteInPlace $out/lib/node_modules/vega-lite/bin/vl2svg \
>
> +            --replace "npx -p vega vg2svg"  "${self.vega-cli}/bin/vg2svg"
>
> +          substituteInPlace $out/lib/node_modules/vega-lite/bin/vl2png \
>
> +            --replace "npx -p vega vg2png"  "${self.vega-cli}/bin/vg2png"
>
> +      '';
>
>
> Sorry for the nitpick, but it should be perfect now!
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/97908#pullrequestreview-492002491>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAT2HK7AGDYY33KHZW4DWL3SGS6RDANCNFSM4RKVLFJQ>
> .
>
