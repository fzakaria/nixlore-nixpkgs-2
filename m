From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shadowsocks-v2ray-plugin: init at 1.3.1
Date: Mon, 17 Aug 2020 22:08:54 +0000
Message-ID: <95567.rc471802054@nixpkgs.nixlore.dev>
In-Reply-To: <95567.patch.7c452fec9d4d@nixpkgs.nixlore.dev>
References: <95567@nixpkgs.nixlore.dev> <95567.patch.7c452fec9d4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95567#discussion_r471802054
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/shadowsocks-v2ray-plugin/default.nix b/pkgs/tools/networking/shadowsocks-v2ray-plugin/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +buildGoModule rec {
> +  pname = "shadowsocks-v2ray-plugin";
> +  version = "1.3.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "shadowsocks";
> +    repo = "shadowsocks-v2ray";

```suggestion
    repo = "v2ray-plugin";
```
