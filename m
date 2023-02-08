From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma5Packages.kimageformats: enable RAW image support
Date: Wed, 08 Feb 2023 01:12:03 +0000
Message-ID: <215135.c1421741787@nixpkgs.nixlore.dev>
In-Reply-To: <215135@nixpkgs.nixlore.dev>
References: <215135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215135#issuecomment-1421741787
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checked build log to see if libraw is picked up
```
-- The following OPTIONAL packages have been found:

 * Qt5Core (required version >= 5.15.2)
 * KF5Archive
   Required for the QImage plugin for Krita and OpenRaster images
 * Qt5Widgets (required version >= 5.15.8)
 * Qt5PrintSupport (required version >= 5.15.2)
   Required for the QImage plugin for EPS images
 * OpenEXR, A library for handling OpenEXR high dynamic-range image files, <https://www.openexr.com/>
   Required for the QImage plugin for OpenEXR images
 * libavif (required version >= 0.8.2)
   Required for the QImage plugin for AVIF images
 * PkgConfig
 * LibRaw (required version >= 0.20.2)
   Required for the QImage plugin for RAW images
```
