From: "titanous" <titanous@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnvidia-container: 1.3.1 -> 1.3.3
Date: Fri, 02 Apr 2021 17:28:46 +0000
Message-ID: <118341.c812630034@nixpkgs.nixlore.dev>
In-Reply-To: <118341@nixpkgs.nixlore.dev>
References: <118341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118341#issuecomment-812630034
X-GitHub-Login: titanous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Interesting, I've been using the current version (with `boot.kernelParams = [ "systemd.unified_cgroup_hierarchy=0" ];`) for quite a while. How does the version bump interact with the lack of cgroupv2 support?

This may not be required to get it to work then, though we should still bump the package. I was in a yak shave and ended up bumping this in the process.
