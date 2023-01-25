From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] corrscope: 0.8.0 -> 0.8.1
Date: Wed, 25 Jan 2023 18:39:06 +0000
Message-ID: <193339.c1404060001@nixpkgs.nixlore.dev>
In-Reply-To: <193339@nixpkgs.nixlore.dev>
References: <193339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193339#issuecomment-1404060001
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Very minor update in corrscope itself, just fixes some performance stuff on Darwin by using [`appnope`](https://github.com/minrk/appnope) ("disabling App Nap on macOS >= 10.9", marked Darwin-only in Nixpkgs). Unconditionally, on all platforms. So we need to make that work on all platforms.

Why not patch this to be only required on darwin?
