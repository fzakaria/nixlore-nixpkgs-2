From: "eduardosm" <eduardosm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] calibre 4.23.0 -> 5.10.1
Date: Wed, 30 Dec 2020 20:54:05 +0000
Message-ID: <106550.c752755100@nixpkgs.nixlore.dev>
In-Reply-To: <106550@nixpkgs.nixlore.dev>
References: <106550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106550#issuecomment-752755100
X-GitHub-Login: eduardosm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just an FYI: I've been working on building Calibre 5.81 in a personal overlay with personal packages, and have gotten sip5, pyqt-builder and pyqt5-sip building easily with fetchPypi.
> It looks like my last hurdle is getting PyQt5 package to use the newer sip5 — seems like PyQt might be sensitive to packages it depends on being the exact same versions, even if they _look_ independent, and you get some misdirecting errors from the Python imports.
> 
> I was going to move from my personal packages into a nixpkgs fork to solve this, as it was just getting too messy.
> 
> @hpfr kindly pointed this PR to me, and wondered if anyone's interested in help?

This PR now builds thanks to @ento's commits. The next step is to decide what to do with sip. This PR keeps sip version 4 and adds sip5 as a new package, but there is also a [PR](https://github.com/NixOS/nixpkgs/pull/100129) that just replaces sip 4 with sip 5.
