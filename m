From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/options: add mkAllocModule
Date: Sun, 13 Aug 2023 12:56:15 +0000
Message-ID: <248736.rc1292783671@nixpkgs.nixlore.dev>
In-Reply-To: <248736.patch.f159f9b0e8ef@nixpkgs.nixlore.dev>
References: <248736@nixpkgs.nixlore.dev> <248736.patch.f159f9b0e8ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248736#discussion_r1292783671
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -187,6 +189,188 @@ rec {
> [...]
> +    It allows someone to define a value space, like a port interval, so other
> +    modules can "ask" for a value and the module will check for missing values,
> +    conflicts and invalid candidates and suggest values for these cases that
> +    must be explicitly set.
> +
> +    See RFC 0159 for more specification details.
> +  */
> +  mkAllocModule = {

For the good sake of naming, 
```suggestion
  mkAllocatorModule = {
```
