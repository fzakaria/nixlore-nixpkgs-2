From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pyopencl: 2022.1.6 -> 2022.2.3
Date: Wed, 14 Sep 2022 13:49:36 +0000
Message-ID: <190519.c1246794781@nixpkgs.nixlore.dev>
In-Reply-To: <190519@nixpkgs.nixlore.dev>
References: <190519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190519#issuecomment-1246794781
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sasview is broken on master right now because of pyopencl's decprecated numpy api usage. No reason to stop merging as this fixes things IIUC.
