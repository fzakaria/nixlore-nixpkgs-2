From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packagekit: update to flakes branch
Date: Wed, 29 Jul 2020 03:04:52 +0000
Message-ID: <94055.c665403620@nixpkgs.nixlore.dev>
In-Reply-To: <94055@nixpkgs.nixlore.dev>
References: <94055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94055#issuecomment-665403620
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Haven't tried gui's like gnome-software yet, though, I'm betting they will be broken.

I just tried gnome-packagekit, and it works fairly well. There's probably some polishing that could make it a bit better, but it can do basic search & install.

As for GNOME Software, we need indexing of metainfo to get the prettier displays (https://github.com/NixOS/nixpkgs/issues/15932). I'm not sure if it shows anything without that.
