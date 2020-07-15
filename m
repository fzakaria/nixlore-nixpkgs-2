From: "bagnaram" <bagnaram@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinentry: 1.1.0 -> 2020-07-17
Date: Wed, 15 Jul 2020 19:20:37 +0000
Message-ID: <93196.c658957382@nixpkgs.nixlore.dev>
In-Reply-To: <93196@nixpkgs.nixlore.dev>
References: <93196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93196#issuecomment-658957382
X-GitHub-Login: bagnaram
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to include some logic in this package so that when ${version} = "master" then it builds from source, otherwise use the pre-defined packages.
