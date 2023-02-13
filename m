From: "exarkun" <exarkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311.pkgs.collections-extended: disable
Date: Mon, 13 Feb 2023 12:55:58 +0000
Message-ID: <216147.c1427894409@nixpkgs.nixlore.dev>
In-Reply-To: <216147@nixpkgs.nixlore.dev>
References: <216147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216147#issuecomment-1427894409
X-GitHub-Login: exarkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If upstream doesn't yet support Python 3.11 then disabling the package for Python 3.11 in nixpkgs itself seems like the right move.  Also, upstream hasn't commented on the report for 3 weeks which seems like a sign that they won't promptly resolve the issue.

It would be neat if there were some infrastructure that could point out when the package had been bumped in nixpkgs to a version that supports Python 3.11 so there would be some prompt to un-disable it there, instead of someone having to remember/recognize what's going on.  Is there?

Anyway, looks good to me.
