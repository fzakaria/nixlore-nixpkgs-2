From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME Shell extensions: gsettings does not find the schema.
Date: Tue, 01 Sep 2020 20:07:20 +0000
Message-ID: <92265.c685103153@nixpkgs.nixlore.dev>
In-Reply-To: <92265@nixpkgs.nixlore.dev>
References: <92265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92265#issuecomment-685103153
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is the same root cause for gnome-control-center failing to start which is a major issue for desktop usability.

```
% gnome-control-center

(gnome-control-center:13069): GLib-GIO-ERROR **: 16:04:23.959: Settings schema 'org.gnome.GPaste' is not installed
zsh: trace trap (core dumped)  gnome-control-center

```
