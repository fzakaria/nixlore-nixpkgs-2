From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-22.05] botan2: Fix CVE-2022-43705
Date: Sat, 03 Dec 2022 16:30:14 +0000
Message-ID: <204288.c1336193714@nixpkgs.nixlore.dev>
In-Reply-To: <204288@nixpkgs.nixlore.dev>
References: <204288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204288#issuecomment-1336193714
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok so the existing failures all seem to be `Test error Fixed output RNG ran out of bytes, test bug?`, which I'm not worried about.

A new test fails with `Failure 1: Test error Error reading from src/tests/data/x509/ocsp/bdr-ocsp-resp.der` ... so have we missed a file somewhere?
