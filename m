From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mission-center: 0.2.5 -> 0.3.1
Date: Wed, 23 Aug 2023 07:43:52 +0000
Message-ID: <250565.c1689452444@nixpkgs.nixlore.dev>
In-Reply-To: <250565@nixpkgs.nixlore.dev>
References: <250565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250565#issuecomment-1689452444
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think that the best solution would be to wrap the program. This would get rid of the dmidecode trickery too.

You mean to use `wrapProgram` and add `missioncenter-gatherer` to the $PATH of `missioncenter` ?
