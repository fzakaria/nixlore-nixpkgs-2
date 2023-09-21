From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: JetBrains Fleet
Date: Thu, 21 Sep 2023 05:32:24 +0000
Message-ID: <242322.c1728880662@nixpkgs.nixlore.dev>
In-Reply-To: <242322@nixpkgs.nixlore.dev>
References: <242322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242322#issuecomment-1728880662
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sersorrel Just built and ran it off of current master, and this was the result: https://gist.github.com/l0b0/efbbf20b262ae4530a4669d64a7e076b. Is that the error you're getting? The "No such file or directory" is weird, I don't get that (as you can see from the second log file). Is it possible it needs AWT Toolkit as a `propagatedBuildInput`?

Pinging JetBrains IDEA maintainers @edwtjo, @gytis-ivaskevicius, @steinybot, @AnatolyPopov.
