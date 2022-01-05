From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obb: switch to fetchFromGitHub and passthru.tests
Date: Wed, 05 Jan 2022 13:51:39 +0000
Message-ID: <153601.c1005702894@nixpkgs.nixlore.dev>
In-Reply-To: <153601@nixpkgs.nixlore.dev>
References: <153601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153601#issuecomment-1005702894
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also @legendofmiracles the reason for removing the version check is just that it's literally not implemented yet in `v0.0.1` -- I lifted it from the `babashka` derivation originally, where it does work.
