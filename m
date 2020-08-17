From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission: apply RFC0042 and harden the service
Date: Mon, 17 Aug 2020 12:43:19 +0000
Message-ID: <92106.c674858449@nixpkgs.nixlore.dev>
In-Reply-To: <92106@nixpkgs.nixlore.dev>
References: <92106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92106#issuecomment-674858449
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can also testify that one of the alternative downloads directory used by me, besides the watch-dir (handled at https://github.com/NixOS/nixpkgs/pull/95522 ) was inaccessible to transmission. Thus I had to add (besides the `watch-dir`) yet another path to `BindPaths`.

I didn't like all of the hardening at the beginning, but I wasn't sure why.. This was discussed here at https://github.com/NixOS/nixpkgs/pull/92106#discussion_r449915484
