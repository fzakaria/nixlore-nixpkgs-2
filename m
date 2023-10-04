From: "mschuwalow" <mschuwalow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.linuxBuilder: Allow specifying different guest architectures
Date: Wed, 04 Oct 2023 12:32:24 +0000
Message-ID: <258502.c1746783537@nixpkgs.nixlore.dev>
In-Reply-To: <258502@nixpkgs.nixlore.dev>
References: <258502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258502#issuecomment-1746783537
X-GitHub-Login: mschuwalow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This adds unnecessary glue code, is untested and undocumented. Is it even a good idea to run a different guest architecture, or isn't that horribly slow?

I didn't find any tests for the existing linux-builder. If you can advice me how to write tests for this I'm happy to do so.
Regarding performance:
At least for me it was reasonable, but I can't quantify that. And it definitely beats not having anything at all for people that don't have a linux builder available.
