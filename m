From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dragonfly: init at 0.32.0
Date: Thu, 12 Aug 2021 09:47:03 +0000
Message-ID: <131526.rc687559561@nixpkgs.nixlore.dev>
In-Reply-To: <131526.patch.25afe58b96c2@nixpkgs.nixlore.dev>
References: <131526@nixpkgs.nixlore.dev> <131526.patch.25afe58b96c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131526#discussion_r687559561
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kaldi-active-grammar/default.nix b/pkgs/development/python-modules/kaldi-active-grammar/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +  meta = {
> +    description = "Python Kaldi speech recognition";
> +    homepage = "https://github.com/daanzu/kaldi-active-grammar";
> +    license = lib.licenses.agpl3Plus;
> +    maintainers = with lib.maintainers; [ ckie ];
> +    # Other platforms are supported upstream.
> +    platforms = lib.platforms.linux;

```suggestion
  meta = with lib; {
    description = "Python Kaldi speech recognition";
    homepage = "https://github.com/daanzu/kaldi-active-grammar";
    license = licenses.agpl3Plus;
    maintainers = with maintainers; [ ckie ];
    # Other platforms are supported upstream.
    platforms = platforms.linux;
```
