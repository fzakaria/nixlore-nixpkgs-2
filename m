From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptsetup: 2.4.2 -> 2.4.3
Date: Thu, 13 Jan 2022 18:49:38 +0000
Message-ID: <154911.c1012413488@nixpkgs.nixlore.dev>
In-Reply-To: <154911@nixpkgs.nixlore.dev>
References: <154911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154911#issuecomment-1012413488
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testing
- [x] `nixosTests.systemd-cryptenroll`
- [x] `nixosTests.systemd` and
- [x] `nixosTests.installer`

on x86_64-linux, all of which were mentioning cryptsetup.
