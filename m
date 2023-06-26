From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prusa-slicer: 2.5.2 -> 2.6.0
Date: Mon, 26 Jun 2023 07:40:19 +0000
Message-ID: <238921.c1606890680@nixpkgs.nixlore.dev>
In-Reply-To: <238921@nixpkgs.nixlore.dev>
References: <238921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238921#issuecomment-1606890680
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've disabled tests in slic3r_jobs_tests.cpp as they seem to hang, not always though...

I've reproduced this in Ubuntu Distrobox environment, when running with 'ctest -j', i.e. it looks like a race condition under load. I'll report it upstream asap.
