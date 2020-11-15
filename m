From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coreutils, findutils, gnutls: fix build on 32-bit ARM
Date: Sun, 15 Nov 2020 22:19:51 +0000
Message-ID: <103925.c727646851@nixpkgs.nixlore.dev>
In-Reply-To: <103925@nixpkgs.nixlore.dev>
References: <103925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103925#issuecomment-727646851
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

findutils also needs the same patch. I made a copy of the patch, so that we don't have to worry about someone deleting it while another package is still using it.

I'm not sure if there are other packages that use gnulib and need this patch.
