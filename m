From: "dawidd6" <dawidd6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman: add required argv0 to wrapper.
Date: Mon, 03 Oct 2022 21:42:36 +0000
Message-ID: <188108.c1266086622@nixpkgs.nixlore.dev>
In-Reply-To: <188108@nixpkgs.nixlore.dev>
References: <188108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188108#issuecomment-1266086622
X-GitHub-Login: dawidd6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting `conmon_env_vars` in `containers.conf` with `PATH=<nix-profile-bin>:/bin:/sbin` might help. Dunno why but it solved the issue on my end.
