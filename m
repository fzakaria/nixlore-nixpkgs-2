From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [22.05] php: 7.4.29 -> 7.4.30, 8.0.19 -> 8.0.20, 8.1.6 -> 8.1.7
Date: Fri, 08 Jul 2022 16:30:10 +0000
Message-ID: <180739.r1033142764@nixpkgs.nixlore.dev>
In-Reply-To: <180739@nixpkgs.nixlore.dev>
References: <180739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180739#pullrequestreview-1033142764
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Very good that we backport this, including the PHP 7.4 bump.

However, two things:
1. Please don't mention github usernames in commit messages, that may cause email notifications to this user in unexpected ways.
2. Split it up into three separate commits referring to the correct attribute, so in effect the messages should have the titles like: `php74: 7.4.29 -> 7.4.30`, `php80: 8.0.19 -> 8.0.20`, `php81: 8.1.6 -> 8.1.7`.

Even if they are split up and have separate titles, it's still fine to have changelogs and CVE's and such linked in the commit body.
