From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: remove aligned_alloc hack on Darwin
Date: Sat, 15 Apr 2023 09:35:34 +0000
Message-ID: <226089.c1509702370@nixpkgs.nixlore.dev>
In-Reply-To: <226089@nixpkgs.nixlore.dev>
References: <226089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226089#issuecomment-1509702370
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I understand the comment the idea is to unconditionally disable the feature to make sure the final result does not depend on macos host. Do all macos versions now implement `aligned_malloc`? Do we use hermetic headers now? (AFAIU we don't). Or will we start requiring `aligned_malloc` for all macos users who pull from hydra?
