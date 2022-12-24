From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minio: 2022-10-24T18-35-07Z -> 2022-12-12T19-27-27Z
Date: Sat, 24 Dec 2022 10:29:42 +0000
Message-ID: <199529.c1364505662@nixpkgs.nixlore.dev>
In-Reply-To: <199529@nixpkgs.nixlore.dev>
References: <199529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199529#issuecomment-1364505662
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm merging this. If you are still using the old storage format you can switch to `services.minio.package = minio_legacy_fs;` as documented in https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md#backward-incompatibilities-sec-release-2305-incompatibilities
