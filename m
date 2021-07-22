From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coreaction: init at 4.2.0
Date: Thu, 22 Jul 2021 14:14:30 +0000
Message-ID: <131024.r712839639@nixpkgs.nixlore.dev>
In-Reply-To: <131024@nixpkgs.nixlore.dev>
References: <131024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131024#pullrequestreview-712839639
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Lastly, could you fix the commit order & contents?
- the dependency `libcsys` should be committed before the application `coreaction` that uses it, and
- the `libcsys` commit shouldn't contain the patch addition to `coreaction`, that belongs in the `coreaction` commit.

LGTM otherwise, x86_64 builds here and aarch64 builds on OfBorg.
