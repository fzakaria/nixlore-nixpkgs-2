From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] python310Packages.django: migrate to django_4
Date: Wed, 02 Aug 2023 01:03:50 +0000
Message-ID: <245436.c1661308547@nixpkgs.nixlore.dev>
In-Reply-To: <245436@nixpkgs.nixlore.dev>
References: <245436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245436#issuecomment-1661308547
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> makes totally sense for me, but as this is including a major jump on the version and i remember some pain points when moving from 3 -> 4 for my app, i would at least name it also in the release notes for 23.11 that the default has moved.

This is mostly a change that affects maintainers, not users, so I'm not convinced. Apps in nixpkgs mostly pin to either `django_3` or `django_4` anyway. Only libraries are primarily tested against whatever `django` points to.
