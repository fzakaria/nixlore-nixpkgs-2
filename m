From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.urllib3: 1.26.14 -> 2.0.3
Date: Thu, 06 Jul 2023 06:26:14 +0000
Message-ID: <241825.c1623065161@nixpkgs.nixlore.dev>
In-Reply-To: <241825@nixpkgs.nixlore.dev>
References: <241825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241825#issuecomment-1623065161
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This triggers over 5000+ rebuilds, thus can't go to `master`. Also, it will probably break a couple of hundreds packages as they have a constrain for urllib3<2.

https://github.com/urllib3/urllib3/releases/tag/2.0.0
