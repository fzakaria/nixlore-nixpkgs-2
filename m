From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] matterbridge: 1.12.1 -> 1.12.2
Date: Thu, 03 Jun 2021 14:42:33 +0000
Message-ID: <125342.c853923847@nixpkgs.nixlore.dev>
In-Reply-To: <125342@nixpkgs.nixlore.dev>
References: <125342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125342#issuecomment-853923847
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog

```
Enhancements
* general: Add a MessageClipped option to set your own clipped message. Closes #1359 (#1487)
* discord: Add AllowMention to restrict allowed mentions (#1462)
* matrix: Add MxId/Token login option for Matrix (#1438)
* nctalk: Support sending file URLs (nctalk) (#1489)
* nctalk: Add support for message deletion (nctalk) (#1492)
* whatsapp: Handle document messages (whatsapp) (#1475)
Bugfixes
* general: Update vendored libs
* matrix: Fix content body issue for redactions (matrix) (#1496)
* telegram: Add libwebp-dev to tgs.Dockerfile fixes Telegram sticker to WebP rendering (#1476)
* whatsapp: Rename .jpe files to .jpg Fixes #1463 (whatsapp) (#1485)
* whatsapp: Fix crash on encountering VideoMessage (whatsapp) (#1483)
This release couldn't exist without the following contributors:
@AvinashReddy3108, @chrisbobbe, @jaywink, @Funatiker, @computeronix, @alexandregv, @gary-kim, @SuperSandro2000
```
