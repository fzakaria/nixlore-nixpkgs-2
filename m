From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patchelf: add patch: false alarm for non overlapping sections
Date: Thu, 10 Dec 2020 17:25:18 +0000
Message-ID: <106340.c742668844@nixpkgs.nixlore.dev>
In-Reply-To: <106340@nixpkgs.nixlore.dev>
References: <106340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106340#issuecomment-742668844
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you sure it fixes the problem? My testing of [NixOS/patchelf#255](https://github.com/NixOS/patchelf/issues/255) shows that the error still persists

No.  Sorry!  I probably glanced over the error messages too quickly and failed to spot the difference.  I just tested https://github.com/NixOS/patchelf/issues/255 and the error persists with the patch attached in the pull request at hand.

However, it does fix the tsm-client build.  So these are likely two different bugs.

I'll update the commit message and the text of my pull request accordingly.
