From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/59] Qt 5.15.0
Date: Mon, 21 Sep 2020 15:36:31 +0000
Message-ID: <97242.c696196586@nixpkgs.nixlore.dev>
In-Reply-To: <97242@nixpkgs.nixlore.dev>
References: <97242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97242#issuecomment-696196586
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I settled on a better idea. KDE Applications do not have to be updated in sync with one another; these are separate projects upstream that have just agreed to have a common release schedule. We can downgrade _only_ the packages from 20.08 that require Qt 5.15. That will leave most packages at their latest version, but retain compatibility with Plasma for the remainder!

My clever plan failed: Some of KDE Applications 20.04.3 don't build with the latest KDE Frameworks libraries. I don't want to _also_ downgrade the libraries. So, we're back to Qt 5.15 for the KDE PIM suite. We can retain compatibility with Plasma by bundling the Breeze Qt 5 theme with these applications.
