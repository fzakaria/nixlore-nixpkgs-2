From: "moinakb001" <moinakb001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxcrypt: Fix build error on AVX platform
Date: Mon, 07 Nov 2022 20:06:42 +0000
Message-ID: <200003.c1306125963@nixpkgs.nixlore.dev>
In-Reply-To: <200003@nixpkgs.nixlore.dev>
References: <200003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200003#issuecomment-1306125963
X-GitHub-Login: moinakb001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, should have clarified - build fails when building with gcc.arch = "znver3" because it triggers a warning in the build, which becomes an error with Werror. Its either this or adding a check for a particular architecture.
