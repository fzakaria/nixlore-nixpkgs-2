From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginxModules: add auth-a2aclr
Date: Thu, 19 Aug 2021 18:30:38 +0000
Message-ID: <134332.rc692384147@nixpkgs.nixlore.dev>
In-Reply-To: <134332.patch.f5bbf7c66ca6@nixpkgs.nixlore.dev>
References: <134332@nixpkgs.nixlore.dev> <134332.patch.f5bbf7c66ca6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134332#discussion_r692384147
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/nginx/modules.nix b/pkgs/servers/http/nginx/modules.nix
> @@ -138,13 +171,14 @@ in
> [...]
> -      name = "ipscrub";
> -      owner = "masonicboom";
> -      repo = "ipscrub";
> -      rev = "v1.0.1";
> -      sha256 = "0qcx15c8wbsmyz2hkmyy5yd7qn1n84kx9amaxnfxkpqi05vzm1zz";
> -    } + "/ipscrub";
> +    src = fetchFromGitHub
> +      {

```suggestion
    src = fetchFromGitHub {
```
Why doesn't it keep this? Strange.

Can you throw the formatting into an extra commit?
