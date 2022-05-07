From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: Enable crash reporter by default.
Date: Sat, 07 May 2022 11:21:55 +0000
Message-ID: <171900.c1120191310@nixpkgs.nixlore.dev>
In-Reply-To: <171900@nixpkgs.nixlore.dev>
References: <171900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171900#issuecomment-1120191310
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is a crash report: https://crash-stats.mozilla.org/report/index/b15f3c00-f7b0-43f3-85f6-799e10220507#tab-details

It doesn't seem to have symbols. This is strange because running `coredumpctl gdb` has symbols in the stack trace. I'm not completely up to date with our debugging magic though.

Even still I think this is probably useful to have enabled. It at least gives the error messages and what modules are failing. This can probably be correlated with other reports and used for initial triage. And hopefully serves as a base if we get the symbols wired up properly.
