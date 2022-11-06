From: "jackgerrits" <jackgerrits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] (vowpal-wabbit) 9.0.1 -> 9.5.0
Date: Sun, 06 Nov 2022 18:17:44 +0000
Message-ID: <199878.c1304862069@nixpkgs.nixlore.dev>
In-Reply-To: <199878@nixpkgs.nixlore.dev>
References: <199878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199878#issuecomment-1304862069
X-GitHub-Login: jackgerrits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- `flatbuffers` removed as a dep as the upstream doesn't support installing with `flatbuffer` support currently and this is an experimental feature
- `BUILD_TESTS` workaround removed as upstream now properly understands `BUILD_TESTING`
