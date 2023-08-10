From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_pnpm_8.5.1_=E2=86=92_8.6.x?=
Date: Thu, 10 Aug 2023 15:26:16 +0000
Message-ID: <248366.c1673445748@nixpkgs.nixlore.dev>
In-Reply-To: <248366@nixpkgs.nixlore.dev>
References: <248366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248366#issuecomment-1673445748
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The _latest one is built with the latest node version, while the one without is built with the lte version.
Most times they wont be that different, but the latest one breaks more often.

Im making a PR for the update.
Do you know how to make such a PR yourself if you need to in the future ?

There is a generate.sh script in the node_packages directory, running will generate the diff for you.

Let me know if anything doesnt make sense of course.
