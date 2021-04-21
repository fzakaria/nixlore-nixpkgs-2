From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fishPlugins.done: init at 1.16.0
Date: Wed, 21 Apr 2021 03:39:35 +0000
Message-ID: <119280.rc617178321@nixpkgs.nixlore.dev>
In-Reply-To: <119280.patch.fd44ecd1d894@nixpkgs.nixlore.dev>
References: <119280@nixpkgs.nixlore.dev> <119280.patch.fd44ecd1d894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119280#discussion_r617178321
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/plugins/done.nix b/pkgs/shells/fish/plugins/done.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  checkPlugins = [ fishtape ];
> +  checkPhase = ''
> +    fishtape test/done.fish
> +  '';
> +
> +  meta = {
> +    description = "Automatically receive notifications when long processes finish.";

```suggestion
    description = "Automatically receive notifications when long processes finish";
```
