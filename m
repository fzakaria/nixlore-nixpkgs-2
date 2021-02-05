From: "Rovanion" <Rovanion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] prometheus: Added package prometheus-slurm-exporter
Date: Fri, 05 Feb 2021 12:38:17 +0000
Message-ID: <112010.c774008315@nixpkgs.nixlore.dev>
In-Reply-To: <112010@nixpkgs.nixlore.dev>
References: <112010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112010#issuecomment-774008315
X-GitHub-Login: Rovanion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that I have fixed all your comments @SuperSandro2000, but now the package fails in the test phase due to a binary `squeue` not being present when the tests are run. This binary is part of Slurm, is there a way I can make it available during the tests or should they be disabled?
