From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_keysmith:_0.1_=E2=86=92_0.2?=
Date: Sat, 04 Jul 2020 16:41:07 +0000
Message-ID: <91961.c653787187@nixpkgs.nixlore.dev>
In-Reply-To: <91961@nixpkgs.nixlore.dev>
References: <91961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91961#issuecomment-653787187
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't know why but using fetchurl rather than fetchFromGitHub fixed it.
Further examinating this behaviour, if I exrtact the source directly from the github archive, I don't get the issue anymore. 
And obviously, the sources fetched by `fetchFromGitHub` and does manually fetched are identical.
The issue seems to come from fetchFromGitHub.
