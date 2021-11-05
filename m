From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.intake: disable flaky darwin test
Date: Fri, 05 Nov 2021 20:11:32 +0000
Message-ID: <144698.c962190288@nixpkgs.nixlore.dev>
In-Reply-To: <144698@nixpkgs.nixlore.dev>
References: <144698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144698#issuecomment-962190288
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, also disabled test_flatten_flag (uses local networking) and TestServerV1Source.test_idle_timer (timing-based). I kept the test_second_load_timestamp enabled on 10.13+ since it should be reliable there, but can unconditionally disable it too if that would be simpler.
