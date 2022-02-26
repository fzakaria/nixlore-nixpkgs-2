From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_appstream:_0.14.4_=E2=86=92_0.15.2?=
Date: Sat, 26 Feb 2022 03:26:40 +0000
Message-ID: <161837.c1051544209@nixpkgs.nixlore.dev>
In-Reply-To: <161837@nixpkgs.nixlore.dev>
References: <161837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161837#issuecomment-1051544209
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like a simple revert won't work because https://github.com/ximion/appstream/commit/41426d7bed38c93d146eacf4643c25c676675bc3 is committed 7 minutes after https://github.com/ximion/appstream/commit/c14f306c9795d86881a92eded798b2396b2293f8 and I actually should look at the commit message :rofl: 

> The Qt version there is just too old and repeatedly causes issues -
> however, we can re-enable this once some way to deprecate enums that the
> old moc likes has been found.
> Or we can just wait a few months and test against the new LTS... (the
> cheaty way of doing things :-P)

I am sorry I know applying the patch conditionally is not good idea...

@ofborg build libsForQt512.appstream-qt
@ofborg build libsForQt5.appstream-qt
