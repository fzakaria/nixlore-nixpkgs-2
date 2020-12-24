From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Meta issue for zoom-us
Date: Thu, 24 Dec 2020 03:58:17 +0000
Message-ID: <107495.c750728916@nixpkgs.nixlore.dev>
In-Reply-To: <107495@nixpkgs.nixlore.dev>
References: <107495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107495#issuecomment-750728916
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re: Qt version, we should link against the version of qt5 in nixpkgs as Qt is ABI-compatible within major versions. I believe that if there are issues with using Qt from nixpkgs, we should identify and fix them, as there is no fundamental reason why our Qt shouldn't work beyond us breaking something with patches.
