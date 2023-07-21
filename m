From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_nextcloud_27.0.0_=E2=86=92_27.0.1?=
Date: Fri, 21 Jul 2023 08:00:31 +0000
Message-ID: <244506.c1645171493@nixpkgs.nixlore.dev>
In-Reply-To: <244506@nixpkgs.nixlore.dev>
References: <244506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244506#issuecomment-1645171493
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 I agree with you, major version bumps should be thoroughly tested by someone with manual intervention, however for minor version such as all bumps in 27.y.x, I don't think there is a very big risk for something to break, if there are some integration test running before merging is done.

Also, this GitHub Actions/or using any bot could have the sole purpose of only notifying maintainers of a new version available.
I don't know if it is possible using @r-ryantm as I'm totally not familiar with the automatic workflows that are run in Nixpkgs.

For instance, an automatic issue to bump the version be created if and only if the issue doesn't exist and the version inside the master branch of Nixpkgs is older than the new release.

EDIT : I'm fine using the available infrastructure or recommended one to try and do just that as far as I can get help if there is any non documented process I need to go through
