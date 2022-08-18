From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: Runescape (3)
Date: Thu, 18 Aug 2022 00:22:35 +0000
Message-ID: <124069.c1218749618@nixpkgs.nixlore.dev>
In-Reply-To: <124069@nixpkgs.nixlore.dev>
References: <124069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124069#issuecomment-1218749618
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The problem is that I have to frequently update the hash since it's constantly changing in the debian repo. I'm not sure if we want to include this in nixpkgs because it will almost always be broken due to the constant hash changes.

Hmm. Is this still a problem? [This commit](https://github.com/flathub/com.jagex.RuneScape/commit/0fcdf4f65c5921f96c01a525c19b58610f56810c) on flathub suggests that the URL changes with each release, so presumably that means that the old URL should retain the same hash?

Or does the old URL become inaccessible entirely immediately when a new version is released?
