From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: 7.1.0-6 -> 7.1.0-8
Date: Wed, 22 Sep 2021 14:00:59 +0000
Message-ID: <138031.c924960640@nixpkgs.nixlore.dev>
In-Reply-To: <138031@nixpkgs.nixlore.dev>
References: <138031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138031#issuecomment-924960640
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just realised that 7.1.0-7 contains a [security fix](https://github.com/ImageMagick/ImageMagick/blob/071274b98aa4f12844595d8f14d667406069ef22/ChangeLog#L18):
```
2021-09-11  7.1.0-7  Dirk Lemstra <dirk@lem.....org>
  * Fixed incorrect check when module is used as the domain in policy.xml
    that could allow the use of a disabled module. (reference
    https://github.com/ImageMagick/ImageMagick/security/advisories/GHSA-qvhr-jj4p-j2qr).
```
