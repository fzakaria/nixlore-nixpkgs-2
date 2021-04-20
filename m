From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] julia: cleanup/reorganisation
Date: Tue, 20 Apr 2021 10:52:38 +0000
Message-ID: <117881.c823178549@nixpkgs.nixlore.dev>
In-Reply-To: <117881@nixpkgs.nixlore.dev>
References: <117881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117881#issuecomment-823178549
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Not sure what the greater Nixpkgs community would feel about this. Although my intuition says that both the v1.0.x and v1.5.x expressions are most likely broken and not passing their test suite and only got through due to tests being disable, that does not really automatically mean that we can push something through that we know for a fact will break macOS and aarch64. A can of worms has been opened, so there may still be some time before we see a merge – sadly.

I am fine merging an _addition_ of 1.6 working only on x86_64-linux while 1.5 is kept as is (it does work fine for many things, including the things I want to have available on some aarch64 device). 1.3 can be dropped by now, I guess. Do I understand correctly that 1.0 with tests only enabled on x86_64-linux will be a strict improvement everywhere anyway?

Any «greater Nixpkgs community» fails to consistently take into account that «known-good», «known-bad», and «unclear» cannot be expressed by a single boolean value; but more realistically, for large and complex things «broken» is not actually completely binary but a range.
