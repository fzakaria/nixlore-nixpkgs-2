From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beetsPackages.filetote: init at 1.0.1
Date: Tue, 11 Jun 2024 18:04:49 +0000
Message-ID: <257943.c2161333535@nixpkgs.nixlore.dev>
In-Reply-To: <257943@nixpkgs.nixlore.dev>
References: <257943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257943#issuecomment-2161333535
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build seems to be failing. This is due to the update of beets to v2.0.0. Before this the build completes on my devices.  beets-filetote at the moment doesn't support beets v2, so it might be best to wait until support is available (or otherwise patch beets-filetote to support beets v2 yourself, but I don't know how hard that would turn out to be).
