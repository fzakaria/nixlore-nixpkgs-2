From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] datadog-agent: 6.11.2 -> 7.30.2
Date: Sat, 11 Sep 2021 16:06:40 +0000
Message-ID: <136109.rc706630102@nixpkgs.nixlore.dev>
In-Reply-To: <136109.patch.cdae1d60d154@nixpkgs.nixlore.dev>
References: <136109@nixpkgs.nixlore.dev> <136109.patch.cdae1d60d154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136109#discussion_r706630102
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/dd-agent/integrations-core.nix b/pkgs/tools/networking/dd-agent/integrations-core.nix
> @@ -41,10 +41,10 @@ let
>    src = pkgs.fetchFromGitHub {
>      owner = "DataDog";
>      repo = "integrations-core";
> -    rev = "7e9bebbb5b79ac30c16814ecefdc8f5c63cb4ea4";
> -    sha256 = "0yi7dlbd0rkzzl8cag713r86f40vl87aqrj97ral58csnnj7vfzb";
> +    rev = "7.30.1";

```suggestion
    rev = version;
```
