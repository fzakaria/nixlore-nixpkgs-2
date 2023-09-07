From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pax-utils: Fix build on non-Linux by disabling libcap
Date: Thu, 07 Sep 2023 17:16:19 +0000
Message-ID: <245135.c1710516410@nixpkgs.nixlore.dev>
In-Reply-To: <245135@nixpkgs.nixlore.dev>
References: <245135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245135#issuecomment-1710516410
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately I don’t readily have access to aarch64-darwin hardware to test that, but at least this fixes x86_64-darwin. I assume the aarch64-darwin failure has just been hiding behind the failure this fixes for some time.
