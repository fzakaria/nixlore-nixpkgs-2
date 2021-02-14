From: "Oro" <Oro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: enable display core support for all amd gpus
Date: Sun, 14 Feb 2021 18:36:12 +0000
Message-ID: <109105.c778821111@nixpkgs.nixlore.dev>
In-Reply-To: <109105@nixpkgs.nixlore.dev>
References: <109105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109105#issuecomment-778821111
X-GitHub-Login: Oro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My 2 cents//testing (at least I hope that this helps a potential reviewer/merger): With these kernel patches (as within this PR) an AMD 6800XT on kernel `5.10.12` actually displays. Without any kernel patches it would just stay blank.

```
DRM_AMD_DC_DCN3_0 y
DRM_AMD_DC_HDCP y
DRM_AMD_DC_SI y
```
