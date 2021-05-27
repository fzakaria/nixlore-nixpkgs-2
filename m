From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-desktop: set dbus default for firefox
Date: Thu, 27 May 2021 21:45:59 +0000
Message-ID: <123777.c849962947@nixpkgs.nixlore.dev>
In-Reply-To: <123777@nixpkgs.nixlore.dev>
References: <123777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123777#issuecomment-849962947
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ok, so if we revert this we break wayland and if we keep it we break x11?

seems like it
though i don't currently know of a way to make it work on X11 with this patch
while it can be made to work on wayland without this patch

so i'm going to open a revert PR
