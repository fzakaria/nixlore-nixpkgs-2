From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nfd: init at 0.7.1
Date: Sun, 31 Oct 2021 22:44:06 +0000
Message-ID: <144010.rc739886834@nixpkgs.nixlore.dev>
In-Reply-To: <144010.patch.47087065bcbc@nixpkgs.nixlore.dev>
References: <144010@nixpkgs.nixlore.dev> <144010.patch.47087065bcbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144010#discussion_r739886834
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nfd/default.nix b/pkgs/servers/nfd/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  wafConfigureFlags = [
> +    "--boost-includes=${boost.dev}/include"
> +    "--boost-libs=${boost.out}/lib"
> +  ] ++ lib.optional (!withWebSocket) "--without-websocket";
> +
> +  outputs = [ "out" "dev" ];
> +  meta = with lib; {

```suggestion
  outputs = [ "out" "dev" ];

  meta = with lib; {
```
