From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffoscope: fix build
Date: Sun, 23 May 2021 22:17:20 +0000
Message-ID: <124175.c846632428@nixpkgs.nixlore.dev>
In-Reply-To: <124175@nixpkgs.nixlore.dev>
References: <124175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124175#issuecomment-846632428
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Their implementation looks like it pretty much just does direct output from ffprobe (https://salsa.debian.org/reproducible-builds/diffoscope/-/blob/master/diffoscope/comparators/ffprobe.py) for every line after a "Metadata:" line is found.
