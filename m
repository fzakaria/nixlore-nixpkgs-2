From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flintlock: 0.4.0 -> 0.5.0
Date: Sat, 21 Jan 2023 13:35:08 +0000
Message-ID: <210591.rc1083290957@nixpkgs.nixlore.dev>
In-Reply-To: <210591.patch.4e2bc932ee85@nixpkgs.nixlore.dev>
References: <210591@nixpkgs.nixlore.dev> <210591.patch.4e2bc932ee85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210591#discussion_r1083290957
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/flintlock/default.nix b/pkgs/applications/virtualization/flintlock/default.nix
> @@ -10,16 +10,16 @@
>  
>  buildGoModule rec{
>    pname = "flintlock";
> -  version = "0.4.0";
> +  version = "0.5.0";
>  
>    src = fetchFromGitHub {
>      owner = "weaveworks";

```suggestion
    owner = "weaveworks-liquidmetal";
```
