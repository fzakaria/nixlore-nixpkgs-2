From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Opening an editor window for replying to a message in Evolution mail reboots my machine
Date: Wed, 11 Aug 2021 11:35:12 +0000
Message-ID: <133414.c896751696@nixpkgs.nixlore.dev>
In-Reply-To: <133414@nixpkgs.nixlore.dev>
References: <133414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133414#issuecomment-896751696
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no idea what are good benchmarks, no. Won't be surprised if asking an incompatible VAAPI driver if it can work is slightly worse than just not having it available. I would expect that the packages for OpenCL/VAAPI just won't do anything useful now; a replacement might work or not, no idea. Half of Nixpkgs is a case study in wanting some functionality available without having any clear testcase/regular usecase… (spoiler: it turns out it does not work as a result)
