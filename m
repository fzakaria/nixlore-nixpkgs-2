From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-22.05] bun: init at 0.1.1
Date: Sun, 10 Jul 2022 04:36:45 +0000
Message-ID: <180900.rc917338169@nixpkgs.nixlore.dev>
In-Reply-To: <180900.patch.5195c8446f8e@nixpkgs.nixlore.dev>
References: <180900@nixpkgs.nixlore.dev> <180900.patch.5195c8446f8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180900#discussion_r917338169
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/bun/default.nix b/pkgs/development/web/bun/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://bun.sh";
> +    changelog = "https://github.com/Jarred-Sumner/bun/releases/tag/bun-v${version}";
> +    description = "Incredibly fast JavaScript runtime, bundler, transpiler and package manager – all in one";
> +    sourceProvenance = with sourceTypes; [ binaryNativeCode ];

As ofborg pointed out we don't have #161098 in 22.05

```suggestion
```
