From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] denaro: 2023.2.2 -> 2023.5.0; add updateScript
Date: Sat, 15 Apr 2023 07:39:39 +0000
Message-ID: <226138.c1509615369@nixpkgs.nixlore.dev>
In-Reply-To: <226138@nixpkgs.nixlore.dev>
References: <226138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226138#issuecomment-1509615369
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A note for reviewers: you may noticed that items in FileChooserDialog are invisible. This is [a bug in GTK 4.10](https://discourse.gnome.org/t/strange-filechooserdialog-behaviour-in-gtk-4-10/14435) and is irrelevant with this update PR: It also breaks with denaro 2023.2.2.
