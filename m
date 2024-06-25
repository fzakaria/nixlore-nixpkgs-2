From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nextcloud warns about being unable to write to its configuration directory.
Date: Tue, 25 Jun 2024 22:42:31 +0000
Message-ID: <194951.c2190121289@nixpkgs.nixlore.dev>
In-Reply-To: <194951@nixpkgs.nixlore.dev>
References: <194951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194951#issuecomment-2190121289
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why is this file read-only in the first place?
To quote the docs linked:

> Furthermore, when updating Nextcloud it is required to make the configuration file writable again and to set this switch to false for the update process.

This is _not_ supported by the module, so upgrades will fail anyways.
