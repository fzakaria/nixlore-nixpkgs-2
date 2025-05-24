From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: COSMIC Desktop Environment
Date: Sat, 24 May 2025 17:30:18 +0000
Message-ID: <259641.c2906943399@nixpkgs.nixlore.dev>
In-Reply-To: <259641@nixpkgs.nixlore.dev>
References: <259641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259641#issuecomment-2906943399
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same problem with opening links (hadn't noticed it until now).

The following `.desktop` file works:
```
[Desktop Entry]
Version=1.0
Type=Application
Name=GitHub
Comment=Open GitHub in default browser
Exec=xdg-open https://github.com
Icon=web-browser
Terminal=false
Categories=Network;WebBrowser;
StartupNotify=true
```

I have no idea why updating the `PATH` for the user's systemd session would have any impact on opening links.
