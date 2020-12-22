From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.09] telegram-desktop crashes on startup on wayland (GNOME)
Date: Tue, 22 Dec 2020 10:44:19 +0000
Message-ID: <107367.c749476796@nixpkgs.nixlore.dev>
In-Reply-To: <107367@nixpkgs.nixlore.dev>
References: <107367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107367#issuecomment-749476796
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most likely a GNOME or Telegram-Desktop issue, unfortunately I don't think there's anything we can do here (apart from finding a workaround but I don't use GNOME so I cannot help with that).

Works for me on Sway, maybe because I don't get the following warning:
```
Warning: Ignoring XDG_SESSION_TYPE=wayland on Gnome. Use QT_QPA_PLATFORM=wayland to run on Wayland anyway.
```
