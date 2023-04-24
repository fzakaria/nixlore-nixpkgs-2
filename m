From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deltachat-desktop: 1.36.3 -> 1.36.4
Date: Mon, 24 Apr 2023 22:29:09 +0000
Message-ID: <227454.rc1175835323@nixpkgs.nixlore.dev>
In-Reply-To: <227454.rc1175834485@nixpkgs.nixlore.dev>
References: <227454@nixpkgs.nixlore.dev> <227454.rc1175834485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227454#discussion_r1175835323
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/deltachat-desktop/default.nix b/pkgs/applications/networking/instant-messengers/deltachat-desktop/default.nix
> @@ -21,12 +21,12 @@
> [...]
>  let
>    libdeltachat' = libdeltachat.overrideAttrs (old: rec {
> -    version = "1.112.7";
> +    version = "1.112.8";
>      src = fetchFromGitHub {
>        owner = "deltachat";
>        repo = "deltachat-core-rust";
>        rev = version;

(Let me know if I'm just doing a dumb. Here was the output from the build in nixpkgs-review:)

```
trying https://github.com/deltachat/deltachat-core-rust/archive/1.112.8.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0    14    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
error: cannot download source from any mirror
```
