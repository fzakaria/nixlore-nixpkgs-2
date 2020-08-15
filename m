From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libreoffice: Templates for LibreOffice Impress
Date: Sat, 15 Aug 2020 15:58:17 +0000
Message-ID: <94753.c674415501@nixpkgs.nixlore.dev>
In-Reply-To: <94753@nixpkgs.nixlore.dev>
References: <94753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94753#issuecomment-674415501
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @flokli @rycee I'm a bit unsure if I should add the templates as an optional option in default or put it in wrapper.nix as a plugin. What do you suggest?
> If a wrapper would be a good idea I'd like a suggestion as the wrapper for libreoffice seems to differ a bit from other wappers including plugins.

Can you point libreoffice to a certain location to look for templates at all?

What's the size of these templates when built? Given libreoffice itself is ~500MiB, some more MiB probably are fine, if a version without templates can still be built by passing `null` instead of the templates.
