From: "deinferno" <deinferno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/vmware-host: init at 16.2.3
Date: Sat, 30 Apr 2022 12:05:51 +0000
Message-ID: <169966.c1113977281@nixpkgs.nixlore.dev>
In-Reply-To: <169966@nixpkgs.nixlore.dev>
References: <169966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169966#issuecomment-1113977281
X-GitHub-Login: deinferno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I removed `vmware-networks.path` and `vmware-usbarbitrator.path` because services are started on `multi-user.target` anyway. This should fix `warning: the following units failed: vmware-networks.path`. 

As for mandatory reboot, i don't know any method to load newly built kernel modules without reboot.
