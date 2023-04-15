From: "julian1" <julian1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kicad: 6.0.11 -> 7.0.0
Date: Sat, 15 Apr 2023 05:24:56 +0000
Message-ID: <215985.c1509518915@nixpkgs.nixlore.dev>
In-Reply-To: <215985@nixpkgs.nixlore.dev>
References: <215985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215985#issuecomment-1509518915
X-GitHub-Login: julian1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good work!.

For those who prefer to wait, or are required not to upgrade just yet - is there a way to stay at 6.0.11 version?
git revert doesn't appear to recognize the commit.
 
    $ git remote -v
    origin  git@github.com:NixOS/nixpkgs (fetch)
    origin  git@github.com:NixOS/nixpkgs (push)

    $ git log | head
    [...]
    Date:   Sat Apr 15 11:30:56 2023 +0800

    $ git revert 9a9546ed3cc25f922
    fatal: bad revision '9a9546ed3cc25f922'
