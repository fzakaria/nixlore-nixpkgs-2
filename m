From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rework androidenv package list generation
Date: Sat, 31 Oct 2020 21:27:05 +0000
Message-ID: <89775.c719990433@nixpkgs.nixlore.dev>
In-Reply-To: <89775@nixpkgs.nixlore.dev>
References: <89775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89775#issuecomment-719990433
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we need a discussion about how we respond if Google removes packages from download in Android Studio. Looks like right now it's just the tools, docs, and platform-tools versions, but this also breaks people's configs.

FWIW it seems like the docs are for a single (old) version of Android, maybe that's why they removed them. Note that I haven't readded them yet.
