From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shadowsocks-v2ray-plugin: init at 1.3.1
Date: Mon, 17 Aug 2020 00:58:02 +0000
Message-ID: <95567.rc471184619@nixpkgs.nixlore.dev>
In-Reply-To: <95567.r468114480@nixpkgs.nixlore.dev>
References: <95567@nixpkgs.nixlore.dev> <95567.r468114480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95567#discussion_r471184619
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/v2ray-plugin/default.nix b/pkgs/tools/networking/v2ray-plugin/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  vendorSha256 = "0vzd9v33p4a32f5ic9ir4g5ckis06wpdf07a649h9qalimxnvzfz";
> +
> +  meta = with lib; {
> +    description = "Yet another SIP003 plugin for shadowsocks, based on v2ray";
> +    homepage = "https://github.com/shadowsocks/v2ray-plugin/";
> +    license = licenses.mit;
> +    maintainers = [ maintainers.ahrzb ];
> +    platforms = platforms.all;

`meta.platforms` is set by `buildGoModule`, `platforms.all` isn't needed.
