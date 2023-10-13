From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prosody: remove deprecated libevent
Date: Fri, 13 Oct 2023 10:23:42 +0000
Message-ID: <256738.rc1358078775@nixpkgs.nixlore.dev>
In-Reply-To: <256738.rc1350424174@nixpkgs.nixlore.dev>
References: <256738@nixpkgs.nixlore.dev> <256738.rc1350424174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256738#discussion_r1358078775
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/xmpp/prosody/default.nix b/pkgs/servers/xmpp/prosody/default.nix
> @@ -73,6 +73,7 @@ stdenv.mkDerivation rec {
>      '';
>  
>    passthru = {
> +    withLibevent = withLibevent;

I don't think so

```suggestion
```
