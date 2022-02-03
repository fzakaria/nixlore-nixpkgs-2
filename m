From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "Merge pull request #155048 from mweinelt/python2-must-die"
Date: Thu, 03 Feb 2022 13:16:35 +0000
Message-ID: <157959.c1028981132@nixpkgs.nixlore.dev>
In-Reply-To: <157959@nixpkgs.nixlore.dev>
References: <157959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157959#issuecomment-1028981132
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don’t trust them anymore to support software I use for more than a few years.

Gtk 2 has been in LTS mode for *over a decade*. Python 2 has prolonged their support frame for several years compared to the planned EOL. For reference, the commercial Java ecosystem wants to get paid after a few years for support.

Just because some software is not supported anymore does not make it instantly go away. The old nixpkgs versions are still there, and they won't change. But please understand that people do not want to invest their free time in keeping some obscure software with a handful of users from a past era alive.

> For the record, lilyterm does not depend on Python, it depends on vte, which had an optional dependency on Python, so this should have been unnecessary.

Maybe, yes. Again, if you can bring back the package without those dependencies that would be awesome.
