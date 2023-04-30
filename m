From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/kavita: init
Date: Sun, 30 Apr 2023 01:47:59 +0000
Message-ID: <228002.rc1181150678@nixpkgs.nixlore.dev>
In-Reply-To: <228002.patch.71eb54d28659@nixpkgs.nixlore.dev>
References: <228002@nixpkgs.nixlore.dev> <228002.patch.71eb54d28659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228002#discussion_r1181150678
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/kavita/default.nix b/pkgs/servers/web-apps/kavita/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +}:
> +buildDotnetModule rec {
> +  pname = "kavita";
> +  version = "0.7.1.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "kareadita";
> +    repo = pname;

```suggestion
    repo = "kavita";
```
