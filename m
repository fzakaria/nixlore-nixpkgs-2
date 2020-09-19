From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/59] Qt 5.15.0
Date: Sat, 19 Sep 2020 16:43:27 +0000
Message-ID: <97242.c695330233@nixpkgs.nixlore.dev>
In-Reply-To: <97242@nixpkgs.nixlore.dev>
References: <97242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97242#issuecomment-695330233
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In this case I would argue for downgrading the KDE Applications to 20.04 on the release branch.

I settled on a better idea. KDE Applications do not have to be updated in sync with one another; these are separate projects upstream that have just agreed to have a common release schedule. We can downgrade _only_ the packages from 20.08 that require Qt 5.15. That will leave most packages at their latest version, but retain compatibility with Plasma for the remainder!

Edit: In fact, the applications and libraries requiring Qt 5.15 all seem to belong under the KDE PIM umbrella, so now I'm wondering if we should just separate that subset from the rest of KDE Applications in the future.
