From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acme-selfsigned-ca.service fails
Date: Thu, 25 Nov 2021 11:39:04 +0000
Message-ID: <147348.c979130844@nixpkgs.nixlore.dev>
In-Reply-To: <147348@nixpkgs.nixlore.dev>
References: <147348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147348#issuecomment-979130844
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As a test can you try this (typing on mobile please autocorrect typos  )

Sure:
```
root@porree:~/ > systemctl list-units --state failed
  UNIT                       LOAD   ACTIVE SUB    DESCRIPTION
● acme-selfsigned-ca.service loaded failed failed Generate self-signed certificate authority

LOAD   = Reflects whether the unit definition was properly loaded.
ACTIVE = The high-level unit activation state, i.e. generalization of SUB.
SUB    = The low-level unit activation state, values depend on unit type.
1 loaded units listed.
root@porree:~/ > systemctl reset-failed acme-selfsigned-ca

root@porree:~/ > systemctl list-units --state failed
  UNIT LOAD ACTIVE SUB DESCRIPTION
0 loaded units listed.
root@porree:~/ > for i in {1..50}; do systemctl start acme-selfsigned-ca; done

Job for acme-selfsigned-ca.service failed.
See "systemctl status acme-selfsigned-ca.service" and "journalctl -xeu acme-selfsigned-ca.service" for details.
Job for acme-selfsigned-ca.service failed.
See "systemctl status acme-selfsigned-ca.service" and "journalctl -xeu acme-selfsigned-ca.service" for details.
Job for acme-selfsigned-ca.service failed.
See "systemctl status acme-selfsigned-ca.service" and "journalctl -xeu acme-selfsigned-ca.service" for details.
Job for acme-selfsigned-ca.service failed.
See "systemctl status acme-selfsigned-ca.service" and "journalctl -xeu acme-selfsigned-ca.service" for details.
Job for acme-selfsigned-ca.service failed.
See "systemctl status acme-selfsigned-ca.service" and "journalctl -xeu acme-selfsigned-ca.service" for details.
Job for acme-selfsigned-ca.service failed.
See "systemctl status acme-selfsigned-ca.service" and "journalctl -xeu acme-selfsigned-ca.service" for details.
Job for acme-selfsigned-ca.service failed.
See "systemctl status acme-selfsigned-ca.service" and "journalctl -xeu acme-selfsigned-ca.service" for details.
Job for acme-selfsigned-ca.service failed.
See "systemctl status acme-selfsigned-ca.service" and "journalctl -xeu acme-selfsigned-ca.service" for details.
Job for acme-selfsigned-ca.service failed.
See "systemctl status acme-selfsigned-ca.service" and "journalctl -xeu acme-selfsigned-ca.service" for details.
Job for acme-selfsigned-ca.service failed.
See "systemctl status acme-selfsigned-ca.service" and "journalctl -xeu acme-selfsigned-ca.service" for details.
Job for acme-selfsigned-ca.service failed.
See "systemctl status acme-selfsigned-ca.service" and "journalctl -xeu acme-selfsigned-ca.service" for details.
Job for acme-selfsigned-ca.service failed.
See "systemctl status acme-selfsigned-ca.service" and "journalctl -xeu acme-selfsigned-ca.service" for details.
Job for acme-selfsigned-ca.service failed.
See "systemctl status acme-selfsigned-ca.service" and "journalctl -xeu acme-selfsigned-ca.service" for details.
Job for acme-selfsigned-ca.service failed.
See "systemctl status acme-selfsigned-ca.service" and "journalctl -xeu acme-selfsigned-ca.service" for details.
Job for acme-selfsigned-ca.service failed.
See "systemctl status acme-selfsigned-ca.service" and "journalctl -xeu acme-selfsigned-ca.service" for details.
Job for acme-selfsigned-ca.service failed.
See "systemctl status acme-selfsigned-ca.service" and "journalctl -xeu acme-selfsigned-ca.service" for details.
Job for acme-selfsigned-ca.service failed.
See "systemctl status acme-selfsigned-ca.service" and "journalctl -xeu acme-selfsigned-ca.service" for details.
Job for acme-selfsigned-ca.service failed.
See "systemctl status acme-selfsigned-ca.service" and "journalctl -xeu acme-selfsigned-ca.service" for details.
Job for acme-selfsigned-ca.service failed.
See "systemctl status acme-selfsigned-ca.service" and "journalctl -xeu acme-selfsigned-ca.service" for details.
Job for acme-selfsigned-ca.service failed.
See "systemctl status acme-selfsigned-ca.service" and "journalctl -xeu acme-selfsigned-ca.service" for details.
Job for acme-selfsigned-ca.service failed.
See "systemctl status acme-selfsigned-ca.service" and "journalctl -xeu acme-selfsigned-ca.service" for details.
Job for acme-selfsigned-ca.service failed.
See "systemctl status acme-selfsigned-ca.service" and "journalctl -xeu acme-selfsigned-ca.service" for details.
Job for acme-selfsigned-ca.service failed.
See "systemctl status acme-selfsigned-ca.service" and "journalctl -xeu acme-selfsigned-ca.service" for details.
Job for acme-selfsigned-ca.service failed.
See "systemctl status acme-selfsigned-ca.service" and "journalctl -xeu acme-selfsigned-ca.service" for details.
Job for acme-selfsigned-ca.service failed.
See "systemctl status acme-selfsigned-ca.service" and "journalctl -xeu acme-selfsigned-ca.service" for details.
Job for acme-selfsigned-ca.service failed.
See "systemctl status acme-selfsigned-ca.service" and "journalctl -xeu acme-selfsigned-ca.service" for details.
Job for acme-selfsigned-ca.service failed.
See "systemctl status acme-selfsigned-ca.service" and "journalctl -xeu acme-selfsigned-ca.service" for details.
Job for acme-selfsigned-ca.service failed.
See "systemctl status acme-selfsigned-ca.service" and "journalctl -xeu acme-selfsigned-ca.service" for details.
Job for acme-selfsigned-ca.service failed.
See "systemctl status acme-selfsigned-ca.service" and "journalctl -xeu acme-selfsigned-ca.service" for details.
Job for acme-selfsigned-ca.service failed.
See "systemctl status acme-selfsigned-ca.service" and "journalctl -xeu acme-selfsigned-ca.service" for details.
Job for acme-selfsigned-ca.service failed.
See "systemctl status acme-selfsigned-ca.service" and "journalctl -xeu acme-selfsigned-ca.service" for details.
Job for acme-selfsigned-ca.service failed.
See "systemctl status acme-selfsigned-ca.service" and "journalctl -xeu acme-selfsigned-ca.service" for details.
Job for acme-selfsigned-ca.service failed.
See "systemctl status acme-selfsigned-ca.service" and "journalctl -xeu acme-selfsigned-ca.service" for details.
Job for acme-selfsigned-ca.service failed.
See "systemctl status acme-selfsigned-ca.service" and "journalctl -xeu acme-selfsigned-ca.service" for details.
Job for acme-selfsigned-ca.service failed.
See "systemctl status acme-selfsigned-ca.service" and "journalctl -xeu acme-selfsigned-ca.service" for details.
Job for acme-selfsigned-ca.service failed.
See "systemctl status acme-selfsigned-ca.service" and "journalctl -xeu acme-selfsigned-ca.service" for details.
Job for acme-selfsigned-ca.service failed.
See "systemctl status acme-selfsigned-ca.service" and "journalctl -xeu acme-selfsigned-ca.service" for details.
Job for acme-selfsigned-ca.service failed.
See "systemctl status acme-selfsigned-ca.service" and "journalctl -xeu acme-selfsigned-ca.service" for details.
Job for acme-selfsigned-ca.service failed.
See "systemctl status acme-selfsigned-ca.service" and "journalctl -xeu acme-selfsigned-ca.service" for details.
Job for acme-selfsigned-ca.service failed.
See "systemctl status acme-selfsigned-ca.service" and "journalctl -xeu acme-selfsigned-ca.service" for details.
Job for acme-selfsigned-ca.service failed.
See "systemctl status acme-selfsigned-ca.service" and "journalctl -xeu acme-selfsigned-ca.service" for details.
Job for acme-selfsigned-ca.service failed.
See "systemctl status acme-selfsigned-ca.service" and "journalctl -xeu acme-selfsigned-ca.service" for details.
Job for acme-selfsigned-ca.service failed.
See "systemctl status acme-selfsigned-ca.service" and "journalctl -xeu acme-selfsigned-ca.service" for details.
Job for acme-selfsigned-ca.service failed.
See "systemctl status acme-selfsigned-ca.service" and "journalctl -xeu acme-selfsigned-ca.service" for details.
Job for acme-selfsigned-ca.service failed.
See "systemctl status acme-selfsigned-ca.service" and "journalctl -xeu acme-selfsigned-ca.service" for details.
root@porree:~/ > systemctl status acme-selfsigned-ca

× acme-selfsigned-ca.service - Generate self-signed certificate authority
     Loaded: loaded (/etc/systemd/system/acme-selfsigned-ca.service; linked; vendor preset: enabled)
     Active: failed (Result: start-limit-hit) since Wed 2021-11-24 15:16:21 CET; 21h ago
  Condition: start condition failed at Thu 2021-11-25 12:34:51 CET; 14s ago
             └─ ConditionPathExists=!/var/lib/acme/.minica/key.pem was not met
    Process: 28079 ExecStart=/nix/store/dfr0wc8dpnds6zlrvgn5j98aj6rafd6a-unit-script-acme-selfsigned-ca-start/bin/acme-selfsigned-ca-start (code=exited, status=0/SUCCESS)
   Main PID: 28079 (code=exited, status=0/SUCCESS)
         IP: 0B in, 0B out
        CPU: 238ms

Nov 25 12:34:52 porree systemd[1]: Failed to start Generate self-signed certificate authority.
Nov 25 12:34:52 porree systemd[1]: acme-selfsigned-ca.service: Start request repeated too quickly.
Nov 25 12:34:52 porree systemd[1]: acme-selfsigned-ca.service: Failed with result 'start-limit-hit'.
Nov 25 12:34:52 porree systemd[1]: Failed to start Generate self-signed certificate authority.
Nov 25 12:34:52 porree systemd[1]: acme-selfsigned-ca.service: Start request repeated too quickly.
Nov 25 12:34:52 porree systemd[1]: acme-selfsigned-ca.service: Failed with result 'start-limit-hit'.
Nov 25 12:34:52 porree systemd[1]: Failed to start Generate self-signed certificate authority.
Nov 25 12:34:52 porree systemd[1]: acme-selfsigned-ca.service: Start request repeated too quickly.
Nov 25 12:34:52 porree systemd[1]: acme-selfsigned-ca.service: Failed with result 'start-limit-hit'.
Nov 25 12:34:52 porree systemd[1]: Failed to start Generate self-signed certificate authority.
```
The start seems to fail on all tries.


> Can you take a quick scan further back up the logs see if there's anything obvious?

This is the full log as shown by `journalctl -u acme-selfsigned-ca.service` 
https://gist.github.com/pinpox/d79ab04cd0448596973533d6c6dcede8
