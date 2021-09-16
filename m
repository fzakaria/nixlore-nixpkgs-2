From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "zfsUnstable: 2.1.0 -> unstable-2021-08-30"
Date: Thu, 16 Sep 2021 18:28:39 +0000
Message-ID: <136340.c921143312@nixpkgs.nixlore.dev>
In-Reply-To: <136340@nixpkgs.nixlore.dev>
References: <136340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136340#issuecomment-921143312
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you read the edit to my previous comment? 2.1.0 also failed the test suite and is currently shipped as `zfsStable`. Sure, if the majority of tests in the ZTS fail, it's time to get suspicious, but otherwise I'm just going to throw your argument back at you: Do you know enough about ZFS internals to assess its quality by the test suite? Evidently passing all tests is not even required for major releases.

To reiterate my previous point, if you don't want an unstable ZFS, don't use `zfsUnstable`!
