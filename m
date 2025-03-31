From: "cccslater" <cccslater@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plymouth not showing on reboot or shutdown
Date: Mon, 31 Mar 2025 12:16:33 +0000
Message-ID: <191620.c2766048202@nixpkgs.nixlore.dev>
In-Reply-To: <191620@nixpkgs.nixlore.dev>
References: <191620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191620#issuecomment-2766048202
X-GitHub-Login: cccslater
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No matter what theme I set, Plymouth does not show on shutdown/reboot. It thinks it's showing, though:
```
Mar 31 12:59:09 hp systemd[1]: Starting Show Plymouth Power Off Screen...
```

Other lines mentioning Plymouth:
```
Mar 31 12:59:09 hp systemd[1]: plymouth-quit-wait.service: Deactivated successfully.
...
Mar 31 12:59:09 hp systemd[1]: Received SIGRTMIN+20 from PID 1831 (plymouthd).
...
Mar 31 12:59:09 hp systemd[1]: Received SIGRTMIN+20 from PID 1831 (plymouthd).
Mar 31 12:59:09 hp systemd[1]: Started Show Plymouth Power Off Screen.
```

I don't get the above errors about unmounting.
