From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.notifications-android-tv: init at 1.0.0
Date: Wed, 22 Feb 2023 14:52:48 +0000
Message-ID: <217684.r1309378391@nixpkgs.nixlore.dev>
In-Reply-To: <217684@nixpkgs.nixlore.dev>
References: <217684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217684#pullrequestreview-1309378391
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream has [tests](https://github.com/engrbm87/notifications_android_tv/tree/dev/tests) which are not shipped as part of the PyPI tarball. Could you please check if those tests could be executed successfully if the source for GitHub is used (`fetchFromGitHub` and `pytestCheckHook`)?
