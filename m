From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maddy: remove maintainer
Date: Sun, 19 Sep 2021 08:57:25 +0000
Message-ID: <138508.rc711710366@nixpkgs.nixlore.dev>
In-Reply-To: <138508.patch.a6aed3b61fa3@nixpkgs.nixlore.dev>
References: <138508@nixpkgs.nixlore.dev> <138508.patch.a6aed3b61fa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138508#discussion_r711710366
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/maddy/default.nix b/pkgs/servers/maddy/default.nix
> @@ -33,6 +33,6 @@ buildGoModule rec {
>      description = "Composable all-in-one mail server";
>      homepage = "https://foxcpp.dev/maddy";

```suggestion
    homepage = "https://maddy.email";
```
