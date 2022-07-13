From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix: build wkhtmltopdf with patched Qt4
Date: Wed, 13 Jul 2022 23:19:02 +0000
Message-ID: <96379.c1183774058@nixpkgs.nixlore.dev>
In-Reply-To: <96379@nixpkgs.nixlore.dev>
References: <96379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96379#issuecomment-1183774058
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ctheune 

> Great, so now that this has been around for a while and I wanted to push it on for merging, we got reports that this build causes incorrect renderings. I have a version around that has updated build settings that work better.

Have you / Do you need to update the PR with your changes?

> Does anyone have an idea for how to validate rendering quality through tests? In particular, the current build seems to break with some CSS issues, and using the upstream build options from the official build automation works. I'll update this PR later today.

I'm not sure but if you can reproduce the issue with a very small pdf, perhaps you can do binary validation on the resulting pdf?

I can help get this through the finish line as I'll be needing it soon as well.
