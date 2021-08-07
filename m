From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.spleeter: init at 2.2.2
Date: Sat, 07 Aug 2021 23:51:36 +0000
Message-ID: <133039.rc684691247@nixpkgs.nixlore.dev>
In-Reply-To: <133039.patch.da8c42e7c579@nixpkgs.nixlore.dev>
References: <133039@nixpkgs.nixlore.dev> <133039.patch.da8c42e7c579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133039#discussion_r684691247
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spleeter/default.nix b/pkgs/development/python-modules/spleeter/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +
> +  pythonImportsCheck = [ "spleeter" ];
> +
> +  meta = {
> +    homepage = "https://github.com/deezer/spleeter";
> +    description = "Audio source separation library including pretrained models";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ ris ];

```suggestion
  meta = with lib; {
    homepage = "https://github.com/deezer/spleeter";
    description = "Audio source separation library including pretrained models";
    license = licenses.mit;
    maintainers = with maintainers; [ ris ];
```
