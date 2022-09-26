From: "chivay" <chivay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unicorn: 2.0.0-rc7 -> 2.0.0
Date: Mon, 26 Sep 2022 19:46:33 +0000
Message-ID: <193066.c1258535918@nixpkgs.nixlore.dev>
In-Reply-To: <193066@nixpkgs.nixlore.dev>
References: <193066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193066#issuecomment-1258535918
X-GitHub-Login: chivay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisected the build failure to:  https://github.com/unicorn-engine/unicorn/commit/a54dfda14d9f999e0d39089aeedf3ee6e761870c
Although it seems to break in a different place on 2.0.0 :thinking:
