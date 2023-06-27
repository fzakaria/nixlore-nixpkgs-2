From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nifi: 1.21.0 -> 1.22.0
Date: Tue, 27 Jun 2023 16:27:17 +0000
Message-ID: <239554.rc1244029464@nixpkgs.nixlore.dev>
In-Reply-To: <239554.patch.3f9b1469d9ff@nixpkgs.nixlore.dev>
References: <239554@nixpkgs.nixlore.dev> <239554.patch.3f9b1469d9ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239554#discussion_r1244029464
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/nifi/default.nix b/pkgs/servers/web-apps/nifi/default.nix
> @@ -2,11 +2,11 @@
> [...]
>    pname = "nifi";
> -  version = "1.21.0";
> +  version = "1.22.0";
>  
>    src = fetchzip {
>      url = "mirror://apache/nifi/${version}/nifi-${version}-bin.zip";
> -    sha256 = "sha256-AnDvZ9SV+VFdsP6KoqZIPNinAe2erT/IBY4c6i+2iTQ=";
> +    sha256 = "sha256-IzTGsD6nL7UrXuHrJc8Dt1C6r137UjT/V4vES2m/8cg=";

```suggestion
    hash = "sha256-IzTGsD6nL7UrXuHrJc8Dt1C6r137UjT/V4vES2m/8cg=";
```
