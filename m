From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libical: fix cross-compilation
Date: Mon, 28 Sep 2020 23:09:35 +0000
Message-ID: <98818.c700329821@nixpkgs.nixlore.dev>
In-Reply-To: <98818@nixpkgs.nixlore.dev>
References: <98818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98818#issuecomment-700329821
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I created an upstream PR to fix the glib issue, and added it to this PR: https://github.com/libical/libical/pull/439

@ofborg build pkgsCross.armv7l-hf-multiplatform.libical
