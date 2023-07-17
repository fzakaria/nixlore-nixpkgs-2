From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs manual: Don't render Contributing section
Date: Mon, 17 Jul 2023 22:03:14 +0000
Message-ID: <244056.c1638947714@nixpkgs.nixlore.dev>
In-Reply-To: <244056@nixpkgs.nixlore.dev>
References: <244056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244056#issuecomment-1638947714
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@infinisil The distinction between users and contributors is faint and it should stay that way. We want contributions to be easy enough for any sufficiently motivated user to become a contributor.

I don't think it's wrong to have contribution guides in the manual. There is an unwritten convention to use the latest build of the manual for that purpose, and we could just make it explicit. I agree with the rest of your problem statement though:
- Interspersing user and contributor documentation is highly confusing.

  This should be fixed by changing the structure of the rendered manual accordingly

- Maintaining documentation sources that are all over the place is cumbersome and error prone.

  Having READMEs in each directory is probably a good idea, and we should also render them to the manual. We should not expect all users or contributors to navigate GitHub or even find the plain source files. The web, despite all its flaws, is still the most accessible digital technology we have in practice. We'd be missing out on a lot of mindshare if we hide away the crucial onboarding bits from our largest audience.
