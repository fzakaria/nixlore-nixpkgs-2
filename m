From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 93: limesurvey-3.23.0+200813: 2 advisories [6.1]
Date: Wed, 21 Oct 2020 23:42:42 +0000
Message-ID: <99807.c713997251@nixpkgs.nixlore.dev>
In-Reply-To: <99807@nixpkgs.nixlore.dev>
References: <99807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99807#issuecomment-713997251
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also looked a bit at the problem. The patches are

CVE-2020-11456: https://github.com/LimeSurvey/LimeSurvey/commit/04b118acce2a74306f365ef329cbe00efc399b26
CVE-2020-11455: https://github.com/LimeSurvey/LimeSurvey/commit/daf50ebb16574badfb7ae0b8526ddc5871378f1b

I know nothing about PHP but these patches clearly don't apply to `3.23.7+201006` (our current version) and from looking at the code I don't see an easy way to adapt them. So my guess is that #100354 indeed solved the issue for us.
