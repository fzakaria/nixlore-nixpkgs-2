From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gradience: init at 0.4.1
Date: Tue, 29 Nov 2022 06:10:47 +0000
Message-ID: <189542.c1330135300@nixpkgs.nixlore.dev>
In-Reply-To: <189542@nixpkgs.nixlore.dev>
References: <189542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189542#issuecomment-1330135300
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gradience made some assumptions that you are using the GNOME desktop. I worked around this using the following command:

```
dconf write /org/gnome/desktop/background/picture-uri-dark "'file://'"
```
