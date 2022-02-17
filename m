From: "sagehane" <sagehane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fcitx5 doesn't work on GNOME Wayland
Date: Thu, 17 Feb 2022 08:25:43 +0000
Message-ID: <129442.c1042689152@nixpkgs.nixlore.dev>
In-Reply-To: <129442@nixpkgs.nixlore.dev>
References: <129442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129442#issuecomment-1042689152
X-GitHub-Login: sagehane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried that too. The issue seems to be that the wrong Addon Config Dir was being read, so I opened an issue at https://github.com/NixOS/nixpkgs/issues/160437.

I do find it weird that nobody else other than me seems to have encountered it. I wonder if I'm doing something wrong.
