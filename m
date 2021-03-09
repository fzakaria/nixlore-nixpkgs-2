From: "d4g" <d4g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pipewire crashes - Command "modules" does not exist
Date: Tue, 09 Mar 2021 14:27:02 +0000
Message-ID: <115492.c793968165@nixpkgs.nixlore.dev>
In-Reply-To: <115492@nixpkgs.nixlore.dev>
References: <115492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115492#issuecomment-793968165
X-GitHub-Login: d4g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed it by removing the linked service files and manually running:
```
systemctl --user daemon-reload 
systemctl --user start pipewire 
systemctl --user start xdg-desktop-portal-wlr 
```
