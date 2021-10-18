From: "ethorsoe" <ethorsoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: FB_SIMPLE
Date: Mon, 18 Oct 2021 18:14:26 +0000
Message-ID: <142015.c946036847@nixpkgs.nixlore.dev>
In-Reply-To: <142015@nixpkgs.nixlore.dev>
References: <142015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142015#issuecomment-946036847
X-GitHub-Login: ethorsoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There was already proposal to use SIMPLEDRM and just drop FB_SIMPLE, in which case there was no such a dependency, but then we would need to build in also DRM and recursive deps, not sure how big pile that is and does it block something else.
```
config DRM_SIMPLEDRM
        tristate "Simple framebuffer driver"
        depends on DRM
```
