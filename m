From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] code-server: 4.0.1 -> 4.8.3
Date: Tue, 15 Nov 2022 19:32:28 +0000
Message-ID: <198791.rc1023185735@nixpkgs.nixlore.dev>
In-Reply-To: <198791.patch.35b6a7722d34@nixpkgs.nixlore.dev>
References: <198791@nixpkgs.nixlore.dev> <198791.patch.35b6a7722d34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198791#discussion_r1023185735
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/code-server/default.nix b/pkgs/servers/code-server/default.nix
> @@ -21,28 +21,28 @@ let
> [...]
>  
>    cloudAgent = buildGoModule rec {
>      pname = "cloud-agent";
> -    version = "0.2.3";
> +    version = "0.2.6";
>  
>      src = fetchFromGitHub {
>        owner = "cdr";

```suggestion
      owner = "coder";
```
