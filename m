From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_gtk4_4.10.4_=E2=86=92_4.13.1?=
Date: Tue, 03 Oct 2023 07:52:31 +0000
Message-ID: <258634.c1744396352@nixpkgs.nixlore.dev>
In-Reply-To: <258634@nixpkgs.nixlore.dev>
References: <258634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258634#issuecomment-1744396352
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/247766 will have 4.12.3. 

4.13.1 is an unstable release, [no distros are shipping it](https://repology.org/project/gtk/versions), we likely won't start looking at it before we start packaging GNOME 46.

Looking at [the zrythm commit](https://gitlab.zrythm.org/zrythm/zrythm/-/commit/859879528ef1a31a9fb9a16d758d7420665d684c) that bumps the GTK version requirement, it makes use of `GskPath`, `GskPathBuilder`, according to the [GTK NEWS](https://gitlab.gnome.org/GNOME/gtk/-/blob/main/NEWS), these APIs are still considered experimental, and may change until 4.14.
