From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bubblewrap doesn't work on Wayland terminals launched with a KDE shortcut
Date: Sat, 13 Aug 2022 18:33:21 +0000
Message-ID: <185582.c1214203356@nixpkgs.nixlore.dev>
In-Reply-To: <185582@nixpkgs.nixlore.dev>
References: <185582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185582#issuecomment-1214203356
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same problem, reported it to kde before thought to find the similar issue here :)
https://bugs.kde.org/show_bug.cgi?id=457844

It happens because of extra capabilities added to the process.
