From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bfs: 2.2.1 -> 2.3
Date: Wed, 19 Jan 2022 11:39:29 +0000
Message-ID: <148871.c1016379072@nixpkgs.nixlore.dev>
In-Reply-To: <148871@nixpkgs.nixlore.dev>
References: <148871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148871#issuecomment-1016379072
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



    More tweaks to PAGER and LESS handling for bfs -help (#76)

    Use 512-byte blocks for -ls when POSIXLY_CORRECT is set (#77)

    Implemented -files0-from FILE to take a list of '\0'-separated starting paths.
    GNU find will implement the same feature in an upcoming release.

    Added colors to -printf output (#62)

    Faster recovery from E2BIG during -exec

Change looks good to me.
