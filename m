From: "dmayle" <dmayle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_prusa-slicer_2.5.0_=E2=86=92_2.6.0_alpha_5?=
Date: Fri, 24 Mar 2023 19:40:36 +0000
Message-ID: <222937.c1483321135@nixpkgs.nixlore.dev>
In-Reply-To: <222937@nixpkgs.nixlore.dev>
References: <222937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222937#issuecomment-1483321135
X-GitHub-Login: dmayle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It uses the updated tbb, and recompiles openvdb so there isn't a conflict between the two packages.
It uses the latest wxGTX, disabling EGL for GLEW because it doesn't work properly (and fixing the Makefile which is broken in the fork).  Finally, it includes the recommended version of nanosvg
