From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] signald: 0.13.1 -> 0.14.1 and add service
Date: Thu, 28 Oct 2021 22:10:08 +0000
Message-ID: <139472.c954263485@nixpkgs.nixlore.dev>
In-Reply-To: <139472@nixpkgs.nixlore.dev>
References: <139472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139472#issuecomment-954263485
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for taking another look @Ma27. It seems like the fixed output hash depends on the platform, so I copied the code from openjfx to choose the hash by platform. It builds for aarch64 in qemu now. I also rebased it on master. The diff to the previous state is here: 68b8e4a9bea2677e43358e38af3d0ed4e982c043
