From: "spiderbit" <spiderbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 'NoneType' object error when trying to start webmacs
Date: Sat, 21 Aug 2021 01:10:08 +0000
Message-ID: <133259.c903029015@nixpkgs.nixlore.dev>
In-Reply-To: <133259@nixpkgs.nixlore.dev>
References: <133259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133259#issuecomment-903029015
X-GitHub-Login: spiderbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok that happend, when I tried to open webmacs without url and then probably not killed it correctly and tried to run it again, if I have no process open and open it with a url then it works.

With a __init__.py file or because I had it open already, and it saved the last open url it doesn't require a url anymore, but with the first start without url it doesn't open a window.

So I guess this bug is mostly fixed, except you want to fix the first open issue that you have to use a url at least once to open the programm.
