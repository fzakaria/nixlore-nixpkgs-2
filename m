From: "PlushBeaver" <PlushBeaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msitools: 0.99 -> 0.100
Date: Sun, 07 Mar 2021 00:07:50 +0000
Message-ID: <114506.c792126663@nixpkgs.nixlore.dev>
In-Reply-To: <114506@nixpkgs.nixlore.dev>
References: <114506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114506#issuecomment-792126663
X-GitHub-Login: PlushBeaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's wait updating beyond 0.100: in version 0.101 at least some files in `bin/` are not executable ([fix in master](https://gitlab.gnome.org/GNOME/msitools/-/commit/25c4353cf173cddeb76c0a2dd6621bcb753cabf8)), `master` doesn't pass upstream CI, and there may be more regressions after upstream transition to meson.
