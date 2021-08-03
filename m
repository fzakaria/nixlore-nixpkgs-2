From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Pantheon 6.0.2
Date: Tue, 03 Aug 2021 04:46:55 +0000
Message-ID: <130380.c891520977@nixpkgs.nixlore.dev>
In-Reply-To: <130380@nixpkgs.nixlore.dev>
References: <130380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130380#issuecomment-891520977
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>check whether the outputs of the following commands are changing

it does

```
[davidak@gaming:~/code/nixpkgs]$ gsettings get org.gnome.settings-daemon.plugins.power sleep-inactive-ac-timeout
0

[davidak@gaming:~/code/nixpkgs]$ gsettings get org.gnome.desktop.session idle-delay
uint32 0

[davidak@gaming:~/code/nixpkgs]$ gsettings get org.gnome.settings-daemon.plugins.power sleep-inactive-ac-timeout
600

[davidak@gaming:~/code/nixpkgs]$ gsettings get org.gnome.desktop.session idle-delay
uint32 300
```
