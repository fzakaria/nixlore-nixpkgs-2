From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rawtherapee: Fix glibc-2.34 malloc build error
Date: Fri, 22 Apr 2022 15:15:58 +0000
Message-ID: <169732.c1106615148@nixpkgs.nixlore.dev>
In-Reply-To: <169732@nixpkgs.nixlore.dev>
References: <169732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169732#issuecomment-1106615148
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jcumming
1) Done (didn't fixup because that'll bother the upstream people, thanks Github, but I can if you want me to).
2) It wouldn't be straightforward, since the upstream commit does not cleanly apply to 5.8, and I had to modify the patch (i.e. add the last two hunks by hand since those functions are gone from the dev branch).
