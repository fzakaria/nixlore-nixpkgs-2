From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-manual: start gradual conversion to markdown
Date: Wed, 23 Dec 2020 11:42:50 +0000
Message-ID: <106847.c750198374@nixpkgs.nixlore.dev>
In-Reply-To: <106847@nixpkgs.nixlore.dev>
References: <106847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106847#issuecomment-750198374
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Copied from https://github.com/NixOS/nixpkgs/pull/107444#discussion_r547917359:

> Keeping both files in sync won't work. People are not aware they need to edit both files when updating docs, and these files will just diverge.

> Yes, pandoc is a heavy ask, but we also build half of firefox due to polkit rules being in javascript, so having pandoc in the build closure is a small problem - and if people want to quickly iterate on a new rebuild, disabling the manual for that local test is probably the better way forward than dumping two different and slowly diverging documentation file formats.
