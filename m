From: "wahjava" <wahjava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed to set up credentials: Protocol error with systemd 254
Date: Mon, 20 Nov 2023 15:44:23 +0000
Message-ID: <258371.c1819315083@nixpkgs.nixlore.dev>
In-Reply-To: <258371@nixpkgs.nixlore.dev>
References: <258371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258371#issuecomment-1819315083
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nope, doesn't work on `nixpkgs-unstable`:

```
Nov 20 15:40:23 marcus (sd-mkdcre[2344]: Changing mount propagation /dev (MS_REC|MS_SLAVE "")
Nov 20 15:40:23 marcus (sd-mkdcre[2344]: Bind-mounting /run/credentials/rosenpass.service on /dev/shm (MS_BIND|MS_REC "")...
Nov 20 15:40:23 marcus (sd-mkdcre[2344]: Changing mount flags /dev/shm (MS_NOSUID|MS_NODEV|MS_NOEXEC|MS_REMOUNT|MS_NOSYMFOLLOW|MS_BIND "")...
Nov 20 15:40:23 marcus (sd-mkdcre[2344]: Failed to write credential 'pqpk': No space left on device
Nov 20 15:40:23 marcus (ss-start)[2342]: (sd-mkdcreds) failed with exit status 1.
Nov 20 15:40:23 marcus (ss-start)[2342]: rosenpass.service: Failed to set up credentials: Protocol error
Nov 20 15:40:23 marcus (ss-start)[2342]: rosenpass.service: Failed at step CREDENTIALS spawning /nix/store/zzy14099zxva74cg4qvhmc4jx1zdk81l-unit-script-rosenpass-start/bin/rosenpass-start: Protocol error
```
