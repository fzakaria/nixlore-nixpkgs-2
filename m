From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 20.03 EOL on November 27th
Date: Tue, 24 Nov 2020 08:44:14 +0000
Message-ID: <101975.c732746778@nixpkgs.nixlore.dev>
In-Reply-To: <101975@nixpkgs.nixlore.dev>
References: <101975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101975#issuecomment-732746778
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @roberth My wish is that 20.03 EOL is postponed until #102340 is resolved.
> Reason is that I had a bunch of KDE Apps not instilling on 20.09 with errors that breeze is marked broken. This has gotten much better in the time since the release.

I am sympathize with the wish but I think that is not going to work. Someone (potentially one of the KDE users has to do the work to improve the situation). We are unlikely to hold everything else back (now that 20.09 has been released). Maintaining 20.03 in addition to 20.09 and unstable is more work than we can probably afford to do in the long run.

> My feeling is that potential new users who trigger the KDE bugs will run away and never come back. Maybe even dis-recommend NixOS to their friends. I think that would be bad.

How will new users end up on the "better" release aka 20.03? The downloads on the website are already pointing towards 20.09. The way you reason about this is more suitable for a release blocker - before the release not after.
