From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rhythmbox: add support for more features (depend on more libraries)
Date: Thu, 22 Jul 2021 13:38:58 +0000
Message-ID: <130118.c884920018@nixpkgs.nixlore.dev>
In-Reply-To: <130118@nixpkgs.nixlore.dev>
References: <130118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130118#issuecomment-884920018
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> more gstreamer plugins

I thought this would make more sense by extending the default for the `gst_plugins` parameter when we have it already.  It seems to be its purpose, and it would retain the ability for users to `.override` the list.

EDIT: the issue didn't notify me before it closed.
