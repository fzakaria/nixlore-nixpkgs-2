From: "divanorama" <divanorama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_5: 5.2.0 -> 5.3.2
Date: Sat, 19 Nov 2022 18:34:00 +0000
Message-ID: <200033.c1320942375@nixpkgs.nixlore.dev>
In-Reply-To: <200033@nixpkgs.nixlore.dev>
References: <200033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200033#issuecomment-1320942375
X-GitHub-Login: divanorama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`bazel` aka `bazel_3` is failing on ofborg on aarc64-darwin, bazel_5 should be fine (works locally at least)

maybe because PR title had `bazel: ` prefix it decided to build bazel_3, requested explicit bazel_5 build now and changed the title
