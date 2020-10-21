From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] GNOME 3.38
Date: Wed, 21 Oct 2020 19:15:34 +0000
Message-ID: <98316.c713818135@nixpkgs.nixlore.dev>
In-Reply-To: <98316@nixpkgs.nixlore.dev>
References: <98316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98316#issuecomment-713818135
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also opened issue for the g-c-c crash https://gitlab.gnome.org/GNOME/gnome-control-center/-/issues/1161

This may sound crazy, but would it help if we'd build g-c-c in a `newScope` where `glib` and possibly other libraries will get debug symbols?
