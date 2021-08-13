From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] discourse: 2.7.5 -> 2.7.7, plugin updates and fixes
Date: Fri, 13 Aug 2021 15:23:03 +0000
Message-ID: <133611.rc688596687@nixpkgs.nixlore.dev>
In-Reply-To: <133611.patch.6fd5a40ccaf0@nixpkgs.nixlore.dev>
References: <133611@nixpkgs.nixlore.dev> <133611.patch.6fd5a40ccaf0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133611#discussion_r688596687
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/discourse.nix b/nixos/tests/discourse.nix
> @@ -55,6 +55,7 @@ import ./make-test-python.nix (
>  
>          services.discourse = {
>            enable = true;
> +          package = pkg;
>            inherit admin;

```suggestion
          inherit admin pkg;
```
