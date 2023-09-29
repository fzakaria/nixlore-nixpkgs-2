From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Enable cross-compilation between both Darwin platforms
Date: Fri, 29 Sep 2023 13:55:37 +0000
Message-ID: <256590.rc1341397228@nixpkgs.nixlore.dev>
In-Reply-To: <256590.patch.fc06820af94a@nixpkgs.nixlore.dev>
References: <256590@nixpkgs.nixlore.dev> <256590.patch.fc06820af94a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256590#discussion_r1341397228
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/Libsystem/default.nix b/pkgs/os-specific/darwin/apple-source-releases/Libsystem/default.nix
> @@ -161,17 +187,7 @@ appleDerivation' stdenv {
>        ln -s libSystem.tbd $out/lib/lib$name.tbd
>      done
>    '' + lib.optionalString withLibresolv ''
> -
> -    # This probably doesn't belong here, but we want to stay similar to glibc, which includes resolv internally...

```suggestion
    # This probably doesn't belong here, but we want to stay similar to glibc, which includes resolv internally...
```
