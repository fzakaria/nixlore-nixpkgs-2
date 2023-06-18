From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-ld: 1.2.1 -> 1.2.2
Date: Sun, 18 Jun 2023 17:12:54 +0000
Message-ID: <237962.rc1233343299@nixpkgs.nixlore.dev>
In-Reply-To: <237962.patch.443d44088dbc@nixpkgs.nixlore.dev>
References: <237962@nixpkgs.nixlore.dev> <237962.patch.443d44088dbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237962#discussion_r1233343299
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nix-ld/default.nix b/pkgs/os-specific/linux/nix-ld/default.nix
> @@ -12,13 +12,13 @@ let
> [...]
> +  version = "1.2.2";
>  
>    src = fetchFromGitHub {
>      owner = "mic92";
>      repo = "nix-ld";
>      rev = version;
> -    sha256 = "sha256-NitUt9LBJMpAbbKC98aRPYMfxZFq3PHH6ieqM4MVO08=";
> +    sha256 = "sha256-+z9t7BLugZO1WhyYEq6FI38TMh2EwfgfAv3RDFSjwtc=";

```suggestion
    hash = "sha256-+z9t7BLugZO1WhyYEq6FI38TMh2EwfgfAv3RDFSjwtc=";
```
