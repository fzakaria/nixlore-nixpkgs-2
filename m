From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/geth: initial service
Date: Tue, 05 Jan 2021 15:26:21 +0000
Message-ID: <106983.c754705387@nixpkgs.nixlore.dev>
In-Reply-To: <106983@nixpkgs.nixlore.dev>
References: <106983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106983#issuecomment-754705387
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 
> 
> > @excogitation I ussually attacht to the node over http via `geth attach http://localhost:8545`. Adding an option would sure be possible. Do you see an advantage in having IPC too? The option could also be added later should the need arise.
> 
> @bachp I do not see an advantage to that. That makes sense.

@excogitation To be honest I don't even know if ipc would work as we use the `DynamicUser` feature from systemd. So the state directory where the ipc file is create might not be accessible by any user, excep the dynamically created one.
