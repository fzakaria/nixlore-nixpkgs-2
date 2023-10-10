From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] emscripten: 3.1.45 -> 3.1.47, binaryen: 114 -> 116
Date: Tue, 10 Oct 2023 20:28:00 +0000
Message-ID: <260267.c1756174016@nixpkgs.nixlore.dev>
In-Reply-To: <260267@nixpkgs.nixlore.dev>
References: <260267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260267#issuecomment-1756174016
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RaitoBezarius solving the missing acorn dependency required putting emscripten-node-modules's output inside emscripten directory, so that things like `tools/acorn-optimizer.js` have access to those modules.
