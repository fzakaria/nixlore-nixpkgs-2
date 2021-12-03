From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: fix S57 data directory
Date: Fri, 03 Dec 2021 22:15:38 +0000
Message-ID: <101200.c985879270@nixpkgs.nixlore.dev>
In-Reply-To: <101200@nixpkgs.nixlore.dev>
References: <101200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101200#issuecomment-985879270
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still interested? This is correct AFAICT, I have a few minor suggestions but I'd be happy to review & merge if you're up for it.

> Does it only write to this directory at build time or also at run time?

Only at build-time, it's ok for the files to be read-only at runtime.
