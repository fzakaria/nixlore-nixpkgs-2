From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubygems: 3.1.3 -> 3.2.16
Date: Tue, 20 Apr 2021 16:32:54 +0000
Message-ID: <119932.rc616852811@nixpkgs.nixlore.dev>
In-Reply-To: <119932.patch.f16053c34d65@nixpkgs.nixlore.dev>
References: <119932@nixpkgs.nixlore.dev> <119932.patch.f16053c34d65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119932#discussion_r616852811
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/ruby/rubygems/default.nix b/pkgs/development/interpreters/ruby/rubygems/default.nix
> @@ -2,22 +2,17 @@
> [...]
>    };
>  
>    patches = [
>      ./0001-add-post-extract-hook.patch
>      ./0002-binaries-with-env-shebang.patch
>      ./0003-gem-install-default-to-user.patch
> -
> -    (fetchpatch {

Please remove fetchpatch from inputs.
