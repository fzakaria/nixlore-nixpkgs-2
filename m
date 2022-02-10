From: "L-as" <L-as@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [bypass staging-next] Merge pull request #157631 from ivanbrennan/re-add-alsa-lib-patch
Date: Thu, 10 Feb 2022 14:25:44 +0000
Message-ID: <158949.c1034983064@nixpkgs.nixlore.dev>
In-Reply-To: <158949@nixpkgs.nixlore.dev>
References: <158949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158949#issuecomment-1034983064
X-GitHub-Login: L-as
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just merge staging if you want this. In any case you can also fix the NixOS module that makes use of this misfeature. `libs.native` is not an ALSA config and we should not patch ALSA to add it.

It's also just ALSA clients that are broken. This excludes most well behaved programs.
