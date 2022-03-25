From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] programs.ssh.knownHosts.<name>.hostNames -> extraHostNames
Date: Fri, 25 Mar 2022 18:35:51 +0000
Message-ID: <155517.c1079299700@nixpkgs.nixlore.dev>
In-Reply-To: <155517@nixpkgs.nixlore.dev>
References: <155517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155517#issuecomment-1079299700
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, then you can't override entries

I still don't understand if this is something special about `knownHosts`. Is the same not true of `systemd.mounts`, `services.smartd.devices`, `services.openssh.listenAddresses`, `networking.interfaces.<name>.ipv4.routes`, etc? None of those have easily overridable entries. This just seems like a general problem with the interplay between modules and lists, not a reason to do things differently here. (unless I'm missing something that makes this situation different, which is completely possible)
