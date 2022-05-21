From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beets: correctly ignore tests
Date: Sat, 21 May 2022 16:30:11 +0000
Message-ID: <173892.r980860039@nixpkgs.nixlore.dev>
In-Reply-To: <173892@nixpkgs.nixlore.dev>
References: <173892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173892#pullrequestreview-980860039
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why don't you use `pytestCheckHook` and modify `disabledTestPaths` in `preCheck`?
