From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: onlyoffice-bin: Fail to start on Wayland, could not load plugin "wayland-egl"
Date: Mon, 28 Jun 2021 12:28:41 +0000
Message-ID: <128485.c869642809@nixpkgs.nixlore.dev>
In-Reply-To: <128485@nixpkgs.nixlore.dev>
References: <128485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128485#issuecomment-869642809
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you try with
```bash
QT_QPA_PLATFORM=wayland onlyoffice-desktopeditors
```
and
```bash
QT_QPA_PLATFORM=xcb onlyoffice-desktopeditors
```
