From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mario: init at version 0.0.155
Date: Wed, 08 Jul 2020 20:07:15 +0000
Message-ID: <90695.c655729143@nixpkgs.nixlore.dev>
In-Reply-To: <90695@nixpkgs.nixlore.dev>
References: <90695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90695#issuecomment-655729143
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unless this requires many new (or different versions of) packages that already exist in Nixpkgs I suppose this is the future. I've expressed several times my dislike to the use of these tools in Nixpkgs, but who am I to block it.

This is indeed a large lock file, yet still smaller than e.g. typical yarn lock files. 

At the same time, this will take time to build, every time, and add considerably to the S3 storage. So far everything is being paid for, but I wonder when the line will be drawn, because as soon as we have several of these lock files it goes fast.
