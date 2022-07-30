From: "MoritzBoehme" <MoritzBoehme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sptlrx: 0.2.0 -> 1.0.0
Date: Sat, 30 Jul 2022 09:04:39 +0000
Message-ID: <183928.rc933776126@nixpkgs.nixlore.dev>
In-Reply-To: <183928.patch.afc28a9d7c56@nixpkgs.nixlore.dev>
References: <183928@nixpkgs.nixlore.dev> <183928.patch.afc28a9d7c56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183928#discussion_r933776126
X-GitHub-Login: MoritzBoehme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sptlrx/default.nix b/pkgs/applications/audio/sptlrx/default.nix
> @@ -2,24 +2,24 @@
> [...]
>  
>    passthru = {
>      updateScript = nix-update-script { attrPath = pname; };
>      tests.version = testers.testVersion {
>        package = sptlrx;
> -      # TODO Wrong version in `0.2.0`. Has been fixed upstream.
> +      # TODO Wrong version in `1.0.0`. Has been fixed upstream.
>        version = "v0.1.0";

```suggestion
```
No longer required
