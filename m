From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] xteve: init at 2.2.0.200
Date: Sun, 22 Jan 2023 14:44:49 +0000
Message-ID: <207509.rc1083467792@nixpkgs.nixlore.dev>
In-Reply-To: <207509.patch.4b36cf8eb35c@nixpkgs.nixlore.dev>
References: <207509@nixpkgs.nixlore.dev> <207509.patch.4b36cf8eb35c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207509#discussion_r1083467792
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/xteve/default.nix b/pkgs/servers/xteve/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +  vendorSha256 = "sha256-oPkSWpqNozfSFLIFsJ+e2pOL6CcR91YHbqibEVF2aSk=";
> +
> +  meta = with lib; {
> +    description = "M3U Proxy for Plex DVR and Emby Live TV";
> +    homepage = "https://github.com/xteve-project/xTeVe";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ nrhelmi AndersonTorres ];

```suggestion
    maintainers = with maintainers; [ nrhelmi ];
```
