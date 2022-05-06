From: "Pablo1107" <Pablo1107@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: allowUnfree is broken
Date: Fri, 06 May 2022 15:49:42 +0000
Message-ID: <171810.c1119759569@nixpkgs.nixlore.dev>
In-Reply-To: <171810@nixpkgs.nixlore.dev>
References: <171810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171810#issuecomment-1119759569
X-GitHub-Login: Pablo1107
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for missing `allowUnfreePredicate`, so that one still works :)

For someone encountering this same issue, a workaround is to add this your nixpkgs config:
`nixpkgs.config.allowUnfreePredicate = (pkg: true);`

This will allow any unfree package to be installed.
