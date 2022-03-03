From: "exarkun" <exarkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.11] python310Packages.treq: 21.5.0 -> 22.1.0
Date: Thu, 03 Mar 2022 14:51:13 +0000
Message-ID: <162631.c1058119395@nixpkgs.nixlore.dev>
In-Reply-To: <162631@nixpkgs.nixlore.dev>
References: <162631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162631#issuecomment-1058119395
X-GitHub-Login: exarkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like a real incompatibility between these library versions.  I filed a ticket upstream - https://github.com/twisted/klein/issues/547.  I have a vague hunch about the problem but I hope a more active upstream klein maintainer will have a better idea and contribute a fix.
