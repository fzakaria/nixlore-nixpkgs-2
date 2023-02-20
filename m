From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: keepassxc tests are failing
Date: Mon, 20 Feb 2023 14:04:50 +0000
Message-ID: <192247.c1437074145@nixpkgs.nixlore.dev>
In-Reply-To: <192247@nixpkgs.nixlore.dev>
References: <192247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192247#issuecomment-1437074145
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test still fails, but with a different message now:

```
(finished: must succeed: ps -e | grep keepassxc, in 0.03 seconds)
machine: waiting for foo.kdbx to appear on screen
machine # [   53.192300] systemd[1]: systemd-hostnamed.service: Deactivated successfully.
machine # [  560.706877] systemd[1]: Started Logrotate Service.
machine # [  560.718448] systemd[1]: logrotate.service: Deactivated successfully.
machine # [  906.956017] systemd[1]: Starting Cleanup of Temporary Directories...
machine # [  907.034273] systemd[1]: systemd-tmpfiles-clean.service: Deactivated successfully.
machine # [  907.036584] systemd[1]: Finished Cleanup of Temporary Directories.
machine # [  907.037323] systemd[1]: run-credentials-systemd\x2dtmpfiles\x2dclean.service.mount: Deactivated successfully.
error: building of '/nix/store/v3i53cc5ldghwqr48wyvp5cy9b3v2nxa-vm-test-run-keepassxc.drv!out' from .drv file timed out after 3600 seconds
```

See also https://github.com/NixOS/nixpkgs/pull/203534#issuecomment-1330541093.
