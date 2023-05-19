From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gd: disable fontconfig when built without Xorg
Date: Fri, 19 May 2023 21:44:31 +0000
Message-ID: <232898.c1555288341@nixpkgs.nixlore.dev>
In-Reply-To: <232898@nixpkgs.nixlore.dev>
References: <232898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232898#issuecomment-1555288341
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build ffmpeg


Apparently on nixos-unstable ffmpeg support this better or the tests are less flaky. On nixos-22.11 I couldn't get it to work reliable.

> with -> without?

Yeah, that's easier to read. I was writing like disable fontconfig together with xorg.
