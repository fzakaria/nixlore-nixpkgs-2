From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix ssh kerberos by removing duplicate ::1 line in /etc/hosts
Date: Sat, 02 Oct 2021 15:57:51 +0000
Message-ID: <129270.r769506149@nixpkgs.nixlore.dev>
In-Reply-To: <129270@nixpkgs.nixlore.dev>
References: <129270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129270#pullrequestreview-769506149
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> One hard-coded for localhost and another line a bit below for the actual hostname of the system.

That's the currently intended behaviour to avoid other bugs. There are quite a few Nixpkgs issues and PRs regarding this. The main discussion was probably in #76542.

Unfortunately all solutions suck...
We should probably open a new meta issue regarding this.
