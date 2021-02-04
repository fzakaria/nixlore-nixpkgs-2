From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] libqb: 0.17.2 -> 2.0.2
Date: Thu, 04 Feb 2021 11:38:13 +0000
Message-ID: <111800.c773243222@nixpkgs.nixlore.dev>
In-Reply-To: <111800@nixpkgs.nixlore.dev>
References: <111800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111800#issuecomment-773243222
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this is probably an API/ABI-breaking update (0.17.2 -> 2.0.2).

The changelog of libqb is not really clear about that. It does not look like the project does semver.

There is no BC explicitly listed in the changelogs of the major versions:
https://github.com/ClusterLabs/libqb/releases/tag/v1.0rc1
https://github.com/ClusterLabs/libqb/releases/tag/v2.0.0
