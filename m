From: "muscaln" <muscaln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcb: init at 1.2
Date: Sat, 03 Dec 2022 15:49:10 +0000
Message-ID: <203916.rc1038801380@nixpkgs.nixlore.dev>
In-Reply-To: <203916.patch.d91dd6b8a4a8@nixpkgs.nixlore.dev>
References: <203916@nixpkgs.nixlore.dev> <203916.patch.d91dd6b8a4a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203916#discussion_r1038801380
X-GitHub-Login: muscaln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/tcb/default.nix b/pkgs/tools/security/tcb/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  patches = [ ./fix-makefiles.patch ];
> +
> +  meta = with lib; {
> +    description = ''
> +      The tcb package contains core components of our tcb suite implementing the alternative
> +      password shadowing scheme on Openwall GNU Linux (Owl).
> +    '';

```suggestion
    description = "Alternative password shadowing scheme";
```
