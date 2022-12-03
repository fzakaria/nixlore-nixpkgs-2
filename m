From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-22.05] botan2: Fix CVE-2022-43705
Date: Sat, 03 Dec 2022 20:04:22 +0000
Message-ID: <204288.c1336248755@nixpkgs.nixlore.dev>
In-Reply-To: <204288@nixpkgs.nixlore.dev>
References: <204288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204288#issuecomment-1336248755
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I've got the (new) tests passing, see my commit @ https://github.com/risicle/nixpkgs/commit/87524595c91f316535da323f96128eb5eccb0223 if anyone wants to try it.

Don't suggest you include the `doCheck = true;` because there are still 10 failing tests from before.
