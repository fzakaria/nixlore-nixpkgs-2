From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt/KDE applications segfault on start due to stale qmlcache
Date: Sat, 24 Sep 2022 00:18:58 +0000
Message-ID: <177720.c1256812257@nixpkgs.nixlore.dev>
In-Reply-To: <177720@nixpkgs.nixlore.dev>
References: <177720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177720#issuecomment-1256812257
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry to jump in "late" with this suggestion, which I quickly looked around and haven't seen mentioned: do we know how badly it affects Qt software if the cache is removed entirely in our builds? Maybe there's some way the cache could be per-process, if cache gains are important in a single process's lifetime?

In other words, can we cheat and literally ignore most of the problem?
