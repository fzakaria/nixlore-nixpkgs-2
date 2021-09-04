From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudatoolkit_11_{3,4}: init at 11.{3,4}.1
Date: Sat, 04 Sep 2021 18:58:48 +0000
Message-ID: <136655.c913022626@nixpkgs.nixlore.dev>
In-Reply-To: <136655@nixpkgs.nixlore.dev>
References: <136655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136655#issuecomment-913022626
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure about updating everything at once, it looks like the cudatoolkits alone have been bumped in the past. I'll defer to @danieldk on this

The package tests are exposed in the `tests` attrset, e.g. `tests.cuda.cuda-library-samples_cudatoolkit_11_4`
