From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/kavita: init
Date: Sun, 30 Apr 2023 01:49:25 +0000
Message-ID: <228002.rc1181150819@nixpkgs.nixlore.dev>
In-Reply-To: <228002.patch.71eb54d28659@nixpkgs.nixlore.dev>
References: <228002@nixpkgs.nixlore.dev> <228002.patch.71eb54d28659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228002#discussion_r1181150819
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/kavita/default.nix b/pkgs/servers/web-apps/kavita/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +  dotnet-runtime = dotnetCorePackages.aspnetcore_6_0;
> +
> +  passthru.tests = { inherit (nixosTests) kavita; };
> +
> +  meta = {
> +    description = "A fast, feature rich, cross platform reading server";
> +    homepage = "https://kavitareader.com";
> +    changelog = "https://github.com/${src.owner}/${src.repo}/releases/tag/${src.rev}";

```suggestion
    changelog = "https://github.com/kareadita/kavita/releases/tag/${src.rev}";
```

No need to parameterize everything.
