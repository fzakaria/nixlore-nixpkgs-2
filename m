From: "t-gebauer" <t-gebauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jdk11_webkit: init
Date: Thu, 23 Mar 2023 18:19:25 +0000
Message-ID: <216611.c1481687292@nixpkgs.nixlore.dev>
In-Reply-To: <216611@nixpkgs.nixlore.dev>
References: <216611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216611#issuecomment-1481687292
X-GitHub-Login: t-gebauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related issue: [libjfxwebkit.so missing in jdk #162064](https://github.com/NixOS/nixpkgs/issues/162064)

~This should probably target `staging`~: https://github.com/NixOS/nixpkgs/pull/206643 has already made some of the same changes there.

Personally, I am not sure about adding a separate `jdk11_webkit` package, but we should definitely fix `openjfx.override { withWebKit = true; }`
