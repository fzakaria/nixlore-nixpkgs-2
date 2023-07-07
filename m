From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tensorflow-lite: 2.5.0 -> 2.13.0, switch build to bazel
Date: Fri, 07 Jul 2023 14:49:39 +0000
Message-ID: <240333.c1625528988@nixpkgs.nixlore.dev>
In-Reply-To: <240333@nixpkgs.nixlore.dev>
References: <240333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240333#issuecomment-1625528988
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ### CVEs
> 
> The previous version was not building because known vulnerabilities (#229370). I'm assuming those should be fixed by now and there are no new open CVEs for the new version but we should verify this to make sure.

The jump to 2.12.0 is a large jump to a fairly new version. 2.13.0 was released two days ago.
I have verified that at least the listed vulns have all been fixed and a quick search has not surfaced any issues with 2.12.0.

That should be enough to merge this whether or not I update it for the 2.13.0 release.
