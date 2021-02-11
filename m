From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harfbuzz: fix cross compilation
Date: Thu, 11 Feb 2021 03:53:01 +0000
Message-ID: <112695.c777187734@nixpkgs.nixlore.dev>
In-Reply-To: <112695@nixpkgs.nixlore.dev>
References: <112695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112695#issuecomment-777187734
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it actually fails on CI due to missing gobject-introspection.

Also I merged https://github.com/NixOS/nixpkgs/pull/111259, which fixes the [introspection error](https://github.com/harfbuzz/harfbuzz/commit/2604201ae0f4f4e5b659d7af00684cb38d79c502). Though it probably still will not work without https://github.com/NixOS/nixpkgs/pull/88222.
