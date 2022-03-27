From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "gmailctl: 0.10.0 -> unstable-2022-03-24"
Date: Sun, 27 Mar 2022 17:15:49 +0000
Message-ID: <165965.c1079977301@nixpkgs.nixlore.dev>
In-Reply-To: <165965@nixpkgs.nixlore.dev>
References: <165965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165965#issuecomment-1079977301
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was about to report you because I suspected it was an attempt to infect all Nixpkgs users of this package with malware coded into gmailctl.

I am not sure which got you thinking this could be malware.
The commit is from https://github.com/mbrt/gmailctl/commit/484bb689866987580e0576165180ef06375a543f which is the tip of master and this is the diff https://github.com/mbrt/gmailctl/compare/v0.10.0...master.

Also if I would like to introduce malware to all users I would choose a package that are more people using and do it a lot more sneaky.

But sure I can add a comment why we track unstable.
