From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quickgui: init at 1.2.8
Date: Sat, 18 Feb 2023 03:07:41 +0000
Message-ID: <216843.rc1110536986@nixpkgs.nixlore.dev>
In-Reply-To: <216843.patch.1d7e7869b917@nixpkgs.nixlore.dev>
References: <216843@nixpkgs.nixlore.dev> <216843.patch.1d7e7869b917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216843#discussion_r1110536986
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/quickgui/default.nix b/pkgs/applications/virtualization/quickgui/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "A Flutter frontend for quickemu";
> +    homepage = "https://github.com/quickemu-project/quickgui";
> +    downloadPage = "https://github.com/quickemu-project/quickgui/releases/tag/v${version}";
> +    changelog = "https://github.com/quickemu-project/quickgui/compare/v1.2.7...v1.2.8";

```suggestion
    changelog = "https://github.com/quickemu-project/quickgui/releases/tag/v${version}";
```
