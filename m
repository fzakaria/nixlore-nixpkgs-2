From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt/KDE applications segfault on start due to stale qmlcache
Date: Sat, 24 Sep 2022 00:45:29 +0000
Message-ID: <177720.c1256819057@nixpkgs.nixlore.dev>
In-Reply-To: <177720@nixpkgs.nixlore.dev>
References: <177720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177720#issuecomment-1256819057
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don’t think it would be that bad, after all it did not exist for 2/3rds of QMLs life. There is a simple environment variable to disable it, and of course the code could be patched out. You are the one with stake in lower spec mobile hardware which is where I would expect it to matter most.

Based on my limited understanding, I don’t think the cache helps at all during a process’s lifetime. But I could be wrong.
