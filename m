From: "nikp123" <nikp123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't set console font in 21.05
Date: Sun, 26 Feb 2023 13:25:45 +0000
Message-ID: <125521.c1445361794@nixpkgs.nixlore.dev>
In-Reply-To: <125521@nixpkgs.nixlore.dev>
References: <125521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125521#issuecomment-1445361794
X-GitHub-Login: nikp123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This still seems relevant
```
× systemd-vconsole-setup.service - Setup Virtual Console
     Loaded: loaded (/etc/systemd/system/systemd-vconsole-setup.service; linked; preset: enabled)
     Active: failed (Result: exit-code) since Sun 2023-02-26 14:07:28 CET; 8s ago
       Docs: man:systemd-vconsole-setup.service(8)
             man:vconsole.conf(5)
    Process: 246192 ExecStart=/nix/store/dxjk0fcjd7ww8d20kha0i5rd02rksqd5-systemd-251.11/lib/systemd/systemd-vconsole-setup (code=exited, status=1/FAILURE)
   Main PID: 246192 (code=exited, status=1/FAILURE)
         IP: 0B in, 0B out
        CPU: 48ms

феб 26 14:07:28 NotThink systemd[1]: Starting Setup Virtual Console...
феб 26 14:07:28 NotThink systemd-vconsole-setup[246193]: setfont: ERROR setfont.c:417 kfont_load_font: Unable to find file: cp437
феб 26 14:07:28 NotThink systemd-vconsole-setup[246192]: /nix/store/lyxids8klmindjf15gikkkkg6vq1f4d9-kbd-2.5.1/bin/setfont failed with exit status 66.
феб 26 14:07:28 NotThink systemd-vconsole-setup[246192]: Setting source virtual console failed, ignoring remaining ones
феб 26 14:07:28 NotThink systemd[1]: systemd-vconsole-setup.service: Main process exited, code=exited, status=1/FAILURE
феб 26 14:07:28 NotThink systemd[1]: systemd-vconsole-setup.service: Failed with result 'exit-code'.
феб 26 14:07:28 NotThink systemd[1]: Failed to start Setup Virtual Console.
```
