From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: graphical-session.target doesn't always start when running wayland sessions
Date: Tue, 19 Apr 2022 12:16:42 +0000
Message-ID: <169143.c1102573808@nixpkgs.nixlore.dev>
In-Reply-To: <169143@nixpkgs.nixlore.dev>
References: <169143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169143#issuecomment-1102573808
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With plasma launched from sddm, `graphical-session.target` *is* being started:

```
systemctl --user status graphical-session.target
● graphical-session.target - Current graphical user session
     Loaded: loaded (/etc/systemd/user/graphical-session.target; static)
    Drop-In: /nix/store/3nkqvbc3di65kgjprwbsbaffm0irphsx-user-units/graphical-session.target.d
             └─overrides.conf
     Active: active since Tue 2022-04-19 19:19:14 +08; 56min ago
      Until: Tue 2022-04-19 19:19:14 +08; 56min ago
       Docs: man:systemd.special(7)

Apr 19 19:19:14 dolores systemd[1021]: Reached target Current graphical user session.
```
