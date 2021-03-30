From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amarok,borg: split doc into separate output
Date: Tue, 30 Mar 2021 08:30:32 +0000
Message-ID: <117945.c810027313@nixpkgs.nixlore.dev>
In-Reply-To: <117945@nixpkgs.nixlore.dev>
References: <117945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117945#issuecomment-810027313
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why are we doing this?

To get down package size.

The borgbackup doc is 7.3MB alone (package without docs is 4.5M) and the amarok doc is 45M (package without is 67M).

> I don't really see the point.

Save diskspace if you don't have docs enabled.
