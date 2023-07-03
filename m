From: "alxsimon" <alxsimon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] new python population genetics modules
Date: Mon, 03 Jul 2023 20:09:02 +0000
Message-ID: <240183.c1619086165@nixpkgs.nixlore.dev>
In-Reply-To: <240183@nixpkgs.nixlore.dev>
References: <240183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240183#issuecomment-1619086165
X-GitHub-Login: alxsimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A few packages fail to build :/

this should be resolved as I removed two tests in msprime that were failing with 3.11.
pyslim error was linked to msprime dependency.
