From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Build Electron from source
Date: Wed, 01 Mar 2023 10:41:40 +0000
Message-ID: <207766.c1449844002@nixpkgs.nixlore.dev>
In-Reply-To: <207766@nixpkgs.nixlore.dev>
References: <207766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207766#issuecomment-1449844002
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 3\. Use gclient in a fixed-output derivation to fetch the chromium source code for unreleased revisions

That probably takes to long to build.

I would say it is fine for now to build all from source where it is easily possible and fall back to binary if the chromium version is way to old and causes to much trouble.
