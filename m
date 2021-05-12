From: "cbondurant" <cbondurant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to Build Qt5 Project
Date: Wed, 12 May 2021 21:56:42 +0000
Message-ID: <122444.c840121727@nixpkgs.nixlore.dev>
In-Reply-To: <122444@nixpkgs.nixlore.dev>
References: <122444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122444#issuecomment-840121727
X-GitHub-Login: cbondurant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the addition of `-p libglvnd` the issue was resolved with the current channel packages, however using the unstable channel I was not able to without also specifying libglvnd. I also did get the wrong Qt packages for my test, Qt5Core should be Qt5Widgets.
