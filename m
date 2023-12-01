From: "Congee" <Congee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] preload: init at 0.6.4
Date: Fri, 01 Dec 2023 16:53:40 +0000
Message-ID: <260902.c1836455406@nixpkgs.nixlore.dev>
In-Reply-To: <260902@nixpkgs.nixlore.dev>
References: <260902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260902#issuecomment-1836455406
X-GitHub-Login: Congee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just enabled this on NixOS 23.11 and the systemd services fails, I get this error message:
> 
> ```
> Dec 01 12:07:58 systemd[1]: Started Loads data into ram during idle time of CPU..
> Dec 01 12:07:58 preload[3433]: cannot open /var/log/preload.log: Permission denied
> Dec 01 12:07:58 systemd[1]: preload.service: Main process exited, code=dumped, status=5/TRAP
> Dec 01 12:07:58 systemd[1]: preload.service: Failed with result 'core-dump'.
> ```
> 
> If I run the binary with `sudo` it seems to be working fine, though.

Saw this issue, too
