From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_kubecolor:_0.0.21_->_0.0.25,_switch_back_to_ups?= =?utf-8?q?tream,_cleanup_maintai=E2=80=A6?=
Date: Thu, 22 Jun 2023 21:21:01 +0000
Message-ID: <238942.c1603333182@nixpkgs.nixlore.dev>
In-Reply-To: <238942@nixpkgs.nixlore.dev>
References: <238942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238942#issuecomment-1603333182
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What was your motivation behind removing ivankovnatsky from meta.maintainers? Did you two talk in private or something?

I sometimes remove not so active looking maintainers to so that a package does not look more active maintained then it really is. In the end I'd rather have one active maintainer on a package instead of 3 inactive.

> To me, it feels like the fork at [kubecolor/kubecolor](https://github.com/kubecolor/kubecolor) should still be preferred over [hidetatz/kubecolor](https://github.com/hidetatz/kubecolor). Considering the diffs between those and comparing the responsiveness and k8s-wide community involvement of each maintainer. [kubecolor/kubecolor@v0.0.20...v0.0.21](https://github.com/kubecolor/kubecolor/compare/v0.0.20...v0.0.21) vs [hidetatz/kubecolor@v0.0.20...v0.0.25](https://github.com/hidetatz/kubecolor/compare/v0.0.20...v0.0.25),

If you take a close look at the diff, then you see that kubecolor/kubecolor has not any significant changes, they mostly changed the import path and also the readme, ci and one code change. Compared to the original which had some more major changes.
