From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {jesec,rakshasa}-rtorrent: allow passthrough of dependency.
Date: Fri, 24 Jun 2022 03:23:06 +0000
Message-ID: <178805.c1165153699@nixpkgs.nixlore.dev>
In-Reply-To: <178805@nixpkgs.nixlore.dev>
References: <178805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178805#issuecomment-1165153699
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I’m happy to add this in the same commit. What’s the correct format for the first line in the case of multiple packages being modified? I don’t think I was able to get an understanding of whether there is a structured format for a change like that.

What I've been using (see [here](https://github.com/NixOS/nixpkgs/pull/169236/commits/69e661230508bf2c4b7b8dbb0518de6c951986ce)) is shell expansion syntax, so `{jesec-,}rtorrent`.
