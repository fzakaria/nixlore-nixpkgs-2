From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.11] atlassian-confluence: 7.14.1 -> 7.17.1
Date: Sat, 04 Jun 2022 10:37:22 +0000
Message-ID: <176222.c1146585569@nixpkgs.nixlore.dev>
In-Reply-To: <176222@nixpkgs.nixlore.dev>
References: <176222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176222#issuecomment-1146585569
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can apply a patch version update instead.

>     Released versions 7.4.17, 7.13.7, 7.14.3, 7.15.2, 7.16.4, 7.17.4 and 7.18.1 which contain a fix for this issue.

https://confluence.atlassian.com/doc/confluence-security-advisory-2022-06-02-1130377146.html?jobid=105602172&subid=1515059745

Actually not, these sources 403 here. So backporting these updates so #176220 later applies.
