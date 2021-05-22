From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ChowKick: init at 1.1.1
Date: Sat, 22 May 2021 14:34:19 +0000
Message-ID: <123935.rc637411102@nixpkgs.nixlore.dev>
In-Reply-To: <123935.patch.a884a6022612@nixpkgs.nixlore.dev>
References: <123935@nixpkgs.nixlore.dev> <123935.patch.a884a6022612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123935#discussion_r637411102
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ChowKick/default.nix b/pkgs/applications/audio/ChowKick/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/Chowdhury-DSP/ChowKick";
> +    description = "Kick synthesizer based on old-school drum machine circuits";
> +    license = with licenses; [ bsd3 ];
> +    maintainers = with maintainers; [ magnetophon ];
> +    platforms = with platforms; all;

```suggestion
    platforms = platforms.all;
```
