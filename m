From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/check-meta: add note for Flake usage
Date: Sun, 30 Jan 2022 03:59:15 +0000
Message-ID: <145714.c1025062954@nixpkgs.nixlore.dev>
In-Reply-To: <145714@nixpkgs.nixlore.dev>
References: <145714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145714#issuecomment-1025062954
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil @thiagokokada @Ma27 I believe I have addressed your feedback. I no longer imply that Flakes have anything to do with pure-eval mode in the commits, and the flake note is displayed always, without a condition. I still think that introducing `lib.inPureEvalMode` could be useful to someone in the same way that `lib.inNixShell` is useful.
