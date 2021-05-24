From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fix jupyterlab on darwin
Date: Mon, 24 May 2021 20:01:12 +0000
Message-ID: <124101.c847298375@nixpkgs.nixlore.dev>
In-Reply-To: <124101@nixpkgs.nixlore.dev>
References: <124101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124101#issuecomment-847298375
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok - I've got to the bottom of my issue - turns out I need to restart my nix daemon one last time at the end of my macos bringup script to get the sandbox-enabling setting to take effect. It does indeed fail now. Let me run a proper test for this now...
