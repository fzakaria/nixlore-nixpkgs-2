From: "zaninime" <zaninime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kustomize: 4.5.4 -> 5.0.2
Date: Mon, 03 Apr 2023 19:18:01 +0000
Message-ID: <224075.rc1156364208@nixpkgs.nixlore.dev>
In-Reply-To: <224075.patch.86a6243b9885@nixpkgs.nixlore.dev>
References: <224075@nixpkgs.nixlore.dev> <224075.patch.86a6243b9885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224075#discussion_r1156364208
X-GitHub-Login: zaninime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kustomize/default.nix b/pkgs/development/tools/kustomize/default.nix
> @@ -15,13 +15,13 @@ buildGoModule rec {
>      owner = "kubernetes-sigs";
>      repo = pname;
>      rev = "kustomize/v${version}";
> -    sha256 = "sha256-7Ode+ONgWJRNSbIpvIjhuT+oVvZgJfByFqS/iSUhcXw=";
> +    sha256 = "sha256-0pykj3vgnxjaya9krq5l9wvxrfazgcxq0la7dg60wqnbyksl2my1";

While we're at it we could change them to the new convention

```suggestion
    hash = "sha256-0pykj3vgnxjaya9krq5l9wvxrfazgcxq0la7dg60wqnbyksl2my1";
```
