From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/versions: dateFormat init
Date: Sun, 30 Apr 2023 09:26:01 +0000
Message-ID: <228802.rc1181197359@nixpkgs.nixlore.dev>
In-Reply-To: <228802.patch.0a8854df74f1@nixpkgs.nixlore.dev>
References: <228802@nixpkgs.nixlore.dev> <228802.patch.0a8854df74f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228802#discussion_r1181197359
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/versions.nix b/lib/versions.nix
> @@ -61,4 +61,17 @@ rec {
>      versionSuffix = lib.removePrefix numericVersion version;
>    in lib.concatStringsSep "." (lib.take n (lib.splitVersion numericVersion ++ lib.genList (_: "0") n)) + versionSuffix;
>  
> +  /* Format date to YYYY-MM-DD. This is usually used with a flake's input lastModifiedDate value.

```suggestion
  /* Format date from YYYYMMDD to YYYY-MM-DD. This is usually used with a flake's input lastModifiedDate value.
```
