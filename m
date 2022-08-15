From: "trepetti" <trepetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swift: 5.5.3 -> 5.6.2
Date: Mon, 15 Aug 2022 17:07:48 +0000
Message-ID: <186476.r1072954091@nixpkgs.nixlore.dev>
In-Reply-To: <186476@nixpkgs.nixlore.dev>
References: <186476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186476#pullrequestreview-1072954091
X-GitHub-Login: trepetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. Thank you for your work. Yes, it is a lot of work updating because of how Apple structures the subrepos and build, which make it basically impossible to automate. There are also some internal inconsistencies in how they invoke Python that don't comply with PEP 394.

Reviewed-by: trepetti <trepetti@users.noreply.github.com>
