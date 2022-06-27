From: "mofrim" <mofrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.cloup: 0.15.0 -> 0.15.1
Date: Mon, 27 Jun 2022 20:07:26 +0000
Message-ID: <179190.c1167830207@nixpkgs.nixlore.dev>
In-Reply-To: <179190@nixpkgs.nixlore.dev>
References: <179190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179190#issuecomment-1167830207
X-GitHub-Login: mofrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

build of `manim`, for which `cloup` is a dependency fails due to failing tests while building cloup-dependency `jupyterlab_server` after commit  b9f50b7803a0d85bea6ef51ab3a75ec43add7a57 by @dotlambda. found out about this through `git bisect`.
