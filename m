From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] prometheus-knot-exporter: 2021-08-21 -> 3.3.1; python310Packages.libknot: init at 3.3.1
Date: Fri, 29 Sep 2023 14:48:49 +0000
Message-ID: <258047.c1741014766@nixpkgs.nixlore.dev>
In-Reply-To: <258047@nixpkgs.nixlore.dev>
References: <258047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258047#issuecomment-1741014766
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I patched libknot for sane defaults on NixOS, so `knotLibraryPath` should ideally default to null and then not be set.
