From: "jojosch" <jojosch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sabnzbd: 3.4.2 -> 3.5.0
Date: Sat, 05 Feb 2022 08:02:55 +0000
Message-ID: <157258.c1030572903@nixpkgs.nixlore.dev>
In-Reply-To: <157258@nixpkgs.nixlore.dev>
References: <157258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157258#issuecomment-1030572903
X-GitHub-Login: jojosch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you merge #157370 as well please, because this PR didn't add a new dependency to pysocks:

```
machine # [   17.829255] sabnzbd[774]: Not all required Python modules are available, please check requirements.txt
machine # [   17.830259] sabnzbd[774]: Missing module: socks
machine # [   17.830787] sabnzbd[774]: You can read more at: https://sabnzbd.org/wiki/installation/install-off-modules
machine # [   17.832084] sabnzbd[774]: If you still experience problems, remove all .pyc files in this folder and subfolders
machine # [   17.920257] systemd[1]: sabnzbd.service: Control process exited, code=exited, status=1/FAILURE
machine # [   17.923267] systemd[1]: sabnzbd.service: Failed with result 'exit-code'.
machine # [   17.924295] systemd[1]: Failed to start sabnzbd server.
```
