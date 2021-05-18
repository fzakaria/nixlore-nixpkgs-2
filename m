From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reproxy: attempt to fix failing tests
Date: Tue, 18 May 2021 20:16:59 +0000
Message-ID: <123579.rc634717062@nixpkgs.nixlore.dev>
In-Reply-To: <123579.patch.da2b5f8db6e8@nixpkgs.nixlore.dev>
References: <123579@nixpkgs.nixlore.dev> <123579.patch.da2b5f8db6e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123579#discussion_r634717062
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/reproxy/default.nix b/pkgs/servers/reproxy/default.nix
> @@ -11,6 +11,14 @@ buildGoModule rec {
>      hash = "sha256-RB3+IU6halnk/2REh2CLDpQN7djn4Y1QuL8y8xppnQw=";
>    };
>  
> +  patches = [
> +    # Larger timeouts for tests that were failing on Hydra.

```suggestion
    # Larger timeouts for tests that were failing on Hydra.
    # Included in next release.
```
