From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 21.05 Feature Freeze
Date: Fri, 07 May 2021 14:17:48 +0000
Message-ID: <121972.c834443363@nixpkgs.nixlore.dev>
In-Reply-To: <121972@nixpkgs.nixlore.dev>
References: <121972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121972#issuecomment-834443363
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If systemd were to be updated to v248, another issue I'd try to fix before the freeze is: #73095. This is to avoid an ominous warning message on each boot.

After 20.09's issues with a systemd major bump, I'm convinced that the Desktop managers will have many issues moving to a version they didn't develop against. Like @vcunat said, the window for release-critical breaking changes was a few weeks ago. If we did have regressions, we would only have one staging cycle to fix them all before branch off.
