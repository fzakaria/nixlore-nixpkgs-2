From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: parallel: please remove or fix
Date: Sat, 23 Jan 2021 14:46:51 +0000
Message-ID: <110584.c766090394@nixpkgs.nixlore.dev>
In-Reply-To: <110584@nixpkgs.nixlore.dev>
References: <110584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110584#issuecomment-766090394
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't interpret the annoying citation nagscreen as a requirement:
> If you use programs that use GNU Parallel [...], please cite:
> If you pay 10000 EUR you should feel free to use GNU Parallel without citing.

Neither of these two sentences says that you are not free to use GNU Parallel without citing.  (Note that it doesn't say "you must cite" or "only if you pay".)

The parallel source code also explicitly says that it is licensed under GPLv3+: https://git.savannah.gnu.org/cgit/parallel.git/tree/src/parallel#n6
We could legally patch out the nagscreen.
