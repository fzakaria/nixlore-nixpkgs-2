From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] baikal: init at 0.9.3
Date: Tue, 24 Oct 2023 01:06:56 +0000
Message-ID: <257455.rc1369437417@nixpkgs.nixlore.dev>
In-Reply-To: <257455.patch.04fce840a052@nixpkgs.nixlore.dev>
References: <257455@nixpkgs.nixlore.dev> <257455.patch.04fce840a052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257455#discussion_r1369437417
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/baikal/package.nix b/pkgs/by-name/ba/baikal/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-cgl6vr00y8V3lYt9OuHyCs13o3z2EKAaO/YgrTWFtwI=";
> +
> +  composerLock = ./composer.lock;
> +
> +  meta = with lib; {
> +    description = "a lightweight CalDAV+CardDAV server. It offers an extensive web interface with easy management of users, address books and calendars";

```suggestion
    description = "A lightweight CalDAV+CardDAV server that offers an extensive web interface with easy management of users, address books and calendars";
```
