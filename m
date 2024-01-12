From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zrythm: 1.0.0-beta.4.9.1 -> 1.0.0-beta.4.12.5
Date: Fri, 12 Jan 2024 14:27:59 +0000
Message-ID: <253765.c1889355182@nixpkgs.nixlore.dev>
In-Reply-To: <253765@nixpkgs.nixlore.dev>
References: <253765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253765#issuecomment-1889355182
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have updated zrythm on my own branch: [PowerUser64@2aeeecc](https://github.com/PowerUser64/nixpkgs/commit/2aeeeccae670d7f6fe9c88b8e8965b433f25c82b). This brings zrythm to its current version (1.0.0-beta.5.1.1). I used `overrideAttrs` to bring gtk to the required release, and updated carla to the latest commit.
> 
> Should I submit a PR with these changes? I don't know whether using `overrideAttrs` inside `buildInputs` is allowed in nixpkgs.

overrideAttrs should be allowed.
