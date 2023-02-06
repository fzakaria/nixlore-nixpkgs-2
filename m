From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkNextcloudDerivation: expose generic as function
Date: Mon, 06 Feb 2023 22:26:02 +0000
Message-ID: <214840.c1419868785@nixpkgs.nixlore.dev>
In-Reply-To: <214840@nixpkgs.nixlore.dev>
References: <214840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214840#issuecomment-1419868785
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

or we move everything under nextcloud have a structure like:

```nix
pkgs.nextcloud = {
  mkNextcloudPackage = { ... };
  nextcloud26 = { ... };
  nextcloud25 = { ... };
  nextcloud24 = { ... };
}
```

also makes aliases super easy.

@Ma27 what do you think?
