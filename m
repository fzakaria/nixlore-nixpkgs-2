From: "totoroot" <totoroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_kapacitor_1.5.7_=E2=86=92_1.7.0?=
Date: Thu, 05 Oct 2023 08:38:46 +0000
Message-ID: <258037.c1748385015@nixpkgs.nixlore.dev>
In-Reply-To: <258037@nixpkgs.nixlore.dev>
References: <258037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258037#issuecomment-1748385015
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MikaelFangel I think you mentioned the wrong person.

I'd say it's best to target a recent commit and package unstable. 1.7.0-rc2 is a while back and 1.6.6 apparently does not include some fixes to CVEs.

1.7.0 is mentioned in [CHANGELOG.md](https://github.com/influxdata/kapacitor/blob/master/CHANGELOG.md), but there is no release. So I think it is best to target the commit made on the date that is mentioned for 1.7.0 in here, but still mark it as unstable in nixpkgs.

I'll create a PR to update the package.
