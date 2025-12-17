From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plymouth not showing on reboot or shutdown
Date: Wed, 17 Dec 2025 15:24:02 +0000
Message-ID: <191620.c3665852067@nixpkgs.nixlore.dev>
In-Reply-To: <191620@nixpkgs.nixlore.dev>
References: <191620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191620#issuecomment-3665852067
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having the exact same issue. I also could not find the logs in `journalctl` and had to transcribe it by hand:

```bash
[  257.826441] (sd-umoun[5052]: Failed to unmount /run/shutdown/mounts/38f870ec48758433: Device or resource busy
[  257.828854] watchdog: watchdog0: watchdog did not stop!
[  257.828909] shutdown[1]: Unable to finalize remaining filesystems, ignoring.
```

Anyone knows what's causing this?
