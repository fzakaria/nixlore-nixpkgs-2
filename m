From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buf-language-server: init at unstable-2022-08-19
Date: Fri, 02 Sep 2022 02:30:41 +0000
Message-ID: <189307.rc961236422@nixpkgs.nixlore.dev>
In-Reply-To: <189307.patch.868783936a5d@nixpkgs.nixlore.dev>
References: <189307@nixpkgs.nixlore.dev> <189307.patch.868783936a5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189307#discussion_r961236422
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/buf-language-server/default.nix b/pkgs/development/tools/buf-language-server/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  vendorSha256 = "sha256-ORzCOmBx6k1GZj6pYLhqPsdneCc7Tt1yHpI5mw5ruFU=";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +  ];
> +
> +  meta = with pkgs.lib; {

```suggestion
  meta = with lib; {
```
