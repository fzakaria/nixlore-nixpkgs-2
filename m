From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kasmweb: init at 1.12.0
Date: Mon, 02 Jan 2023 16:37:34 +0000
Message-ID: <208196.rc1060123819@nixpkgs.nixlore.dev>
In-Reply-To: <208196.patch.dbfe3bd2e70b@nixpkgs.nixlore.dev>
References: <208196@nixpkgs.nixlore.dev> <208196.patch.dbfe3bd2e70b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208196#discussion_r1060123819
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/kasmweb/default.nix b/pkgs/servers/web-apps/kasmweb/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    rm bin/utils/yq*
> +    cp -r bin conf www $out/
> +  '';
> +
> +
> +  meta = with lib; {
> +    homepage = "https://www.kasmweb.com/";
> +    description = "Streaming containerized apps and desktops to end-users.";

```suggestion
    description = "Streaming containerized apps and desktops to end-users";
```
