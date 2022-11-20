From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] librsvg: enable vala on darwin
Date: Sun, 20 Nov 2022 06:14:14 +0000
Message-ID: <200567.rc1027231942@nixpkgs.nixlore.dev>
In-Reply-To: <200567.patch.55fc7a253c21@nixpkgs.nixlore.dev>
References: <200567@nixpkgs.nixlore.dev> <200567.patch.55fc7a253c21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200567#discussion_r1027231942
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/librsvg/default.nix b/pkgs/development/libraries/librsvg/default.nix
> @@ -88,9 +88,7 @@ stdenv.mkDerivation rec {
>    configureFlags = [
>      (lib.enableFeature withIntrospection "introspection")

```suggestion
```
