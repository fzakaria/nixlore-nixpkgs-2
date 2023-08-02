From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] python310Packages.django: migrate to django_4
Date: Wed, 02 Aug 2023 13:46:14 +0000
Message-ID: <245436.c1662244798@nixpkgs.nixlore.dev>
In-Reply-To: <245436@nixpkgs.nixlore.dev>
References: <245436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245436#issuecomment-1662244798
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > makes totally sense for me, but as this is including a major jump on the version and i remember some pain points when moving from 3 -> 4 for my app, i would at least name it also in the release notes for 23.11 that the default has moved.
> 
> This is mostly a change that affects maintainers, not users, so I'm not convinced. Apps in nixpkgs mostly pin to either `django_3` or `django_4` anyway. Only libraries are primarily tested against whatever `django` points to.

That's true for all the packages that are in the nixpkgs, but if some people are using it as a unversioned build input for their private projects, it will break their software.
That is what I meant with the comment. For me I have a project that is using Django and using nixpkgs as build source. If people are not giving _3 or _4 explicitly (either not knowing better or just fine with django_3) they get upgraded after the merge also.

For the nixpkgs content I fully agree to your arguments.
