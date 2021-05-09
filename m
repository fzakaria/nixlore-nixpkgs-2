From: "deluan" <deluan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/navidrome: init module and test
Date: Sun, 09 May 2021 15:55:46 +0000
Message-ID: <106008.c835833377@nixpkgs.nixlore.dev>
In-Reply-To: <106008@nixpkgs.nixlore.dev>
References: <106008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106008#issuecomment-835833377
X-GitHub-Login: deluan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @Sohalt, regarding https://github.com/navidrome/navidrome/pull/677 I don't think using the `systemd` file from Navidrome's `contrib` folder is a good idea. Files in that folder are meant to be used as examples, as they are not used by Navidrome itself. The files are not even maintained properly, meaning that if something changes in Navidrome that breaks those files, they are not updated as they are not tested. I'm actually thinking about removing them from the main repo and adding them to the documentation site as what they are: examples.

Thoughts?
