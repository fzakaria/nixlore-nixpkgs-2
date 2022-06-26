From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreutils: reintroduce patch disabling `SEEK_HOLE` in `cp` for darwin x86_64
Date: Sun, 26 Jun 2022 09:55:32 +0000
Message-ID: <179109.c1166475901@nixpkgs.nixlore.dev>
In-Reply-To: <179109@nixpkgs.nixlore.dev>
References: <179109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179109#issuecomment-1166475901
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If I understand you right, this regression has already reached nixpkgs master.

Yup, that's how I noticed it.

I get the feeling few people build on macos 10.x these days hence only me noticing. But it's "supported" so it should work.
