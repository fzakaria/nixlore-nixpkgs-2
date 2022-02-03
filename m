From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "Merge pull request #155048 from mweinelt/python2-must-die"
Date: Thu, 03 Feb 2022 16:03:03 +0000
Message-ID: <157959.c1029141718@nixpkgs.nixlore.dev>
In-Reply-To: <157959@nixpkgs.nixlore.dev>
References: <157959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157959#issuecomment-1029141718
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For reference, I use lilyterm as my main terminal emulator application, and it didn’t just suddenly stop working because python2 hit an arbitrary milestone.

This arbitrary milestone is know as "Python developers are tired of maintaining Python 2 for more than 10 years".

> @AndersonTorres I am not okay with removing software I maintain without a deprecation period.

Looks an interesting and useful policy to me. However, I never heard of a deprecation period on Nixpkgs before.
On the other hand we do not have a huge team to maintain deprecated software like a whole Python 2 ecosystem.

> For the record, lilyterm does not depend on Python, it depends on vte, which had an optional dependency on Python, so this should have been unnecessary.

This is good news! If VTE is not hard dependent on Py2, it is possible to resurrect it! I will work on it.

However, it should be noted that lilyterm has no new releases for a long time.
