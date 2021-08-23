From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: split dev output
Date: Mon, 23 Aug 2021 00:22:52 +0000
Message-ID: <135340.c903357081@nixpkgs.nixlore.dev>
In-Reply-To: <135340@nixpkgs.nixlore.dev>
References: <135340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135340#issuecomment-903357081
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Further, a typical end user expects manpages for the things she installs.
Indeed it is frustrating to man something and be replied with No manual entry for <...>.
Requiring that a user explicitly installs manpages in order to use them is counterproductive.

That is an error in your configuration because you have manpages turned off 😄

Instead of bikesheeding about a man output we should have probably looked at the dev output change. It caused all packages which use the mpv wrapper to break.
