From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: fix startup by setting systemd as cgroup driver
Date: Tue, 02 Feb 2021 00:30:05 +0000
Message-ID: <111590.c771257571@nixpkgs.nixlore.dev>
In-Reply-To: <111590@nixpkgs.nixlore.dev>
References: <111590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111590#issuecomment-771257571
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good point, I didn't know there was state related to the cgroup backend used. We could decide the default behavior based on the stateVersion in the module and set the system to use the old cgroup API if it's an old stateVersion.
