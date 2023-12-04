From: "rouven0" <rouven0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/50] TLS Support for Bacula
Date: Mon, 04 Dec 2023 17:31:11 +0000
Message-ID: <245923.r1763003277@nixpkgs.nixlore.dev>
In-Reply-To: <245923@nixpkgs.nixlore.dev>
References: <245923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245923#pullrequestreview-1763003277
X-GitHub-Login: rouven0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the diff looks good to me. But you probably want to redo this in 1 or 2 commits to conform to the clean commit style here.

Perhaps one that introduces the tls options and one that migrates `lib.mdDoc` to `mdDoc`
