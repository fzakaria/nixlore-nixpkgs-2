From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests.texlive.binaries: init
Date: Sun, 25 Jun 2023 22:05:35 +0000
Message-ID: <239804.r1497200940@nixpkgs.nixlore.dev>
In-Reply-To: <239804@nixpkgs.nixlore.dev>
References: <239804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239804#pullrequestreview-1497200940
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great work!

I think the `getopt`-hack that makes broken scripts pass the test should be removed and `ltxfileinfo`, `installfont-tl` and `ltxfileinfo` be marked as broken (or ideally the wrapper fixed) before merging, but otherwise this should be good to go. Feel free to ignore the nits remarked below.
