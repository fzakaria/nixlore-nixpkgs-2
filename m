From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] spotify-adblock: init at 1.4
Date: Thu, 15 Apr 2021 16:07:27 +0000
Message-ID: <119367.rc614202837@nixpkgs.nixlore.dev>
In-Reply-To: <119367.patch.ba556122ca13@nixpkgs.nixlore.dev>
References: <119367@nixpkgs.nixlore.dev> <119367.patch.ba556122ca13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119367#discussion_r614202837
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/spotify/spotify-adblock.nix b/pkgs/applications/audio/spotify/spotify-adblock.nix
> @@ -1,29 +1,156 @@
> [...]
> +  # warning message: libcurl-gnutls.so.4: no version information available
> +  # spotify seems to want curl_3 = libcurl 7.15.x = older than 2006-10
> +  # readelf -s /nix/store/*-spotify-unwrapped-*/share/spotify/.spotify-wrapped | grep -i curl
> +  # 520: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND [...]@CURL_GNUTLS_3 (19)
> +
> +  # copy paste from spotify/default.nix:
> +  deps =
> +    [

```suggestion
  deps = [
```
