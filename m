From: "dominikh" <dominikh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.notifications-android-tv: init at 1.0.0
Date: Thu, 02 Mar 2023 06:47:41 +0000
Message-ID: <217684.c1451379118@nixpkgs.nixlore.dev>
In-Reply-To: <217684@nixpkgs.nixlore.dev>
References: <217684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217684#issuecomment-1451379118
X-GitHub-Login: dominikh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Home Assistant is pinning [notifications-android-tv==0.1.5](https://github.com/home-assistant/core/blob/dev/requirements_all.txt#L1215-L1216). This means that the dependency needs an override.

What if 1.0.0 and 0.1.5 differ in most aspects of the build process? 0.1.5 needs setuptools instead of poetry, has different runtime dependencies, and no tests. It doesn't have much in common with the derivation for 1.0.0.

Should we only package 0.1.5, since the only user is home-assistant?
