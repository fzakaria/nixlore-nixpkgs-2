From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.05] python3Packages.distributed: add patch for CVE-2021-42343
Date: Thu, 11 Nov 2021 15:48:38 +0000
Message-ID: <145499.c966410781@nixpkgs.nixlore.dev>
In-Reply-To: <145499@nixpkgs.nixlore.dev>
References: <145499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145499#issuecomment-966410781
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason `python38Packages.streamz` tests are failing on my macos 10.15 system (but not `python39Packages.streamz`), but that also happens with the existing `release-21.05` version, which seems fine on hydra, so I'm ignoring it as a personal quirk.
