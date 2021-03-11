From: "jojosch" <jojosch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pywebview: 3.3.1 -> 3.4
Date: Thu, 11 Mar 2021 12:11:58 +0000
Message-ID: <115915.c796692448@nixpkgs.nixlore.dev>
In-Reply-To: <115915@nixpkgs.nixlore.dev>
References: <115915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115915#issuecomment-796692448
X-GitHub-Login: jojosch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the new version the run.sh scripts now exits with an error code when a test fails (https://github.com/r0x0r/pywebview/compare/3.3.1...3.4#diff-dd0c9cda3917fccebea6cea8d3fb46f46e4fbbeda2d6939864c9aaa9fc9c9571) - the build therefore now fails as expected when _not_ skipping the flaky test.

GitHub seems not to like the above link ... https://github.com/r0x0r/pywebview/commit/81d32b04e7bf5e63edb09cf7830473208d3bde12 is the corresponding commit.
