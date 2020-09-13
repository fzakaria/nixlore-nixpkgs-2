From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/59] Qt 5.15.0
Date: Sun, 13 Sep 2020 18:18:28 +0000
Message-ID: <97242.c691705681@nixpkgs.nixlore.dev>
In-Reply-To: <97242@nixpkgs.nixlore.dev>
References: <97242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97242#issuecomment-691705681
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have another issue that's loosely related to this PR. On the release-20.09 branch the kdeApplications are built using Qt 5.12, but the latest release of the KDE Application bundle, 20.08, seems to require a later version of Qt. At least kdeApplications.kmime is failing to build on the release-20.09 branch, because it is looking for a Qt version >= 5.13. In general the kdeApplications seem to need some fixing on the release-20.09 branch. @ttuegel could you have a look at that?
