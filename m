From: "tfmoraes" <tfmoraes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wxGTK31: 3.1.3 -> 3.1.4 + python3Packages.wxpython_4_1: init at 4.1.0
Date: Fri, 02 Oct 2020 00:48:56 +0000
Message-ID: <98951.c702469730@nixpkgs.nixlore.dev>
In-Reply-To: <98951@nixpkgs.nixlore.dev>
References: <98951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98951#issuecomment-702469730
X-GitHub-Login: tfmoraes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer If I change pwsafe to compile with wxWidgets 3.0 it compiles. Pwsafe Mac, Ubuntu and Debian packages are being created with wxWidgets 3.0 see https://github.com/pwsafe/pwsafe/blob/master/.github/workflows/main.yml and https://github.com/pwsafe/pwsafe/blob/master/Misc/setup-linux-dev-env.sh . Maybe we should use wxWidgets 3.0 too until they support 3.1. If you want, I add a commit in this PR with this change.
