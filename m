From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obb: switch to fetchFromGitHub and passthru.tests
Date: Wed, 05 Jan 2022 14:58:49 +0000
Message-ID: <153601.c1005758928@nixpkgs.nixlore.dev>
In-Reply-To: <153601@nixpkgs.nixlore.dev>
References: <153601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153601#issuecomment-1005758928
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also @legendofmiracles the reason for removing the version check is just that it's literally not implemented yet in `v0.0.1` -- I lifted it from the `babashka` derivation originally, where it does work.

Oh, thanks for clarifying. That was indeed a misunderstanding :sweat_smile:


@thiagokokada I agree, it's a clear design flaw. Maybe one that can somehow be fixed... 
But current best practices want otherwise, and many other packages also do the same hack.
