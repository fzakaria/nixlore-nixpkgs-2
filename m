From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_rPackages.stray_0.1.1_=E2=86=92_0.1.3?=
Date: Mon, 17 Apr 2023 13:10:30 +0000
Message-ID: <226619.c1511313743@nixpkgs.nixlore.dev>
In-Reply-To: <226619@nixpkgs.nixlore.dev>
References: <226619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226619#issuecomment-1511313743
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're getting confused because of a naming clash, the `stray` in `rPackages` is the R package published on CRAN for doing anomaly detection, it has nothing to do with the `stray` crate which is a rust module. Your error message is R saying it can't find a valid R package in the tarball you pointed it to.
