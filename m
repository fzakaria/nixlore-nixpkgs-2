From: "ifd3f" <ifd3f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lxd: Add VMs support
Date: Mon, 11 Apr 2022 18:12:05 +0000
Message-ID: <166858.c1095381625@nixpkgs.nixlore.dev>
In-Reply-To: <166858@nixpkgs.nixlore.dev>
References: <166858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166858#issuecomment-1095381625
X-GitHub-Login: ifd3f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, there seems to be an issue with nixostests:
```
machine # [   11.315508] lxd[909]: Error: exec: "ip": executable file not found in $PATH
machine # [   11.326115] systemd[1]: lxd.service: Main process exited, code=exited, status=1/FAILURE
```
I'll be looking into this issue.
