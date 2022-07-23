From: "aacebedo" <aacebedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papirus-folders: fix missing dependency
Date: Sat, 23 Jul 2022 19:16:00 +0000
Message-ID: <182628.c1193175276@nixpkgs.nixlore.dev>
In-Reply-To: <182628@nixpkgs.nixlore.dev>
References: <182628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182628#issuecomment-1193175276
X-GitHub-Login: aacebedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@romildo By any chance would you have some time to review this please ?
It is linked to the color argument in `papirus-icon-theme` and I don't know why the bug didn't show up when I tested it.
I added a `propagatedBuildInputs` for `getent` hoping it will be available when installing `papirus-icon-theme`
