From: "9p4" <9p4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mission-center: init at 0.2.5
Date: Tue, 08 Aug 2023 16:08:13 +0000
Message-ID: <244632.c1669904151@nixpkgs.nixlore.dev>
In-Reply-To: <244632@nixpkgs.nixlore.dev>
References: <244632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244632#issuecomment-1669904151
X-GitHub-Login: 9p4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a reason the nvtop source is listed separately in this package? Could we not use the one that is already in nixpkgs? That may be one place to start

Mission center actually uses a patched version of nvtop. During the build phase, it modifies the nvtop sources and bundles it. We can't use the one that preexists because it wouldn't have the changes that mission-center needs.
