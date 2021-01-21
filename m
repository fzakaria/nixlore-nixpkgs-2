From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/50] openmpi: 4.0.5 -> 4.1.0
Date: Thu, 21 Jan 2021 16:29:44 +0000
Message-ID: <110194.c764770311@nixpkgs.nixlore.dev>
In-Reply-To: <110194@nixpkgs.nixlore.dev>
References: <110194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110194#issuecomment-764770311
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The openmpi update breaks at least `mpi4py` (the test phase does not run properly in the sandbox anymore). Let's hold back the merge until the problem is solved.
