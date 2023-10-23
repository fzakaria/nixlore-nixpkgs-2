From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ossia-score: init at 3.1.11
Date: Mon, 23 Oct 2023 18:59:10 +0000
Message-ID: <174802.c1775838512@nixpkgs.nixlore.dev>
In-Reply-To: <174802@nixpkgs.nixlore.dev>
References: <174802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174802#issuecomment-1775838512
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the very late update.

I've got some good and bad news:

the good news is that I've updated the PR, and it builds and runs

the bad news is that the latest released ossia-score doesn't support Qt 6.6, so I've pushed a build from master, but we'll need to wait until next release.

Note: I had a compilation issue that I've bypassed by enabling the unity build: `/build/source/src/plugins/score-plugin-gfx/Gfx/Filter/PreviewWidget.hpp:20:36: error: invalid use of incomplete type 'class QWidget'`. @jcelerier do you want me to create an issue?

I also have got very bad graphic card issues on my computer, so I cannot properly test this: there's lots of graphical issues that are probably coming from my end. I'll really appreciate it if someone else could test this PR.

Also, if someone wants to co-maintain ossia-score in nixpkgs, don't hesitate!
