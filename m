From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.regex: 2022.3.2 -> 2022.3.15
Date: Fri, 01 Apr 2022 03:49:20 +0000
Message-ID: <165464.c1085386990@nixpkgs.nixlore.dev>
In-Reply-To: <165464@nixpkgs.nixlore.dev>
References: <165464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165464#issuecomment-1085386990
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverted in python-updates (#166489) due to weird breakages in dateparser. https://github.com/scrapinghub/dateparser/issues/1045
