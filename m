From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ipfs: remove separate ipfs-init systemd unit
Date: Fri, 23 Apr 2021 08:00:31 +0000
Message-ID: <120254.c825474345@nixpkgs.nixlore.dev>
In-Reply-To: <120254@nixpkgs.nixlore.dev>
References: <120254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120254#issuecomment-825474345
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my server where I had ipfs installed before I got:

```
Apr 23 07:58:14 eve systemd[1]: Starting InterPlanetary File System (IPFS) daemon...
Apr 23 07:58:15 eve ipfs-pre-start[722431]: Error: ipfs repo needs migration
Apr 23 07:58:15 eve systemd[1]: ipfs.service: Control process exited, code=exited, status=1/FAILURE
Apr 23 07:58:15 eve systemd[1]: ipfs.service: Failed with result 'exit-code'.
Apr 23 07:58:15 eve systemd[1]: Failed to start InterPlanetary File System (IPFS) daemon.
Apr 23 07:58:15 eve systemd[1]: ipfs.service: Scheduled restart job, restart counter is at 1.
Apr 23 07:58:15 eve systemd[1]: Stopped InterPlanetary File System (IPFS) daemon.
Apr 23 07:58:15 eve systemd[1]: Starting InterPlanetary File System (IPFS) daemon...
```

Is there a way to make this repo migration in the systemd unit itself?
