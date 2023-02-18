From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGraalvmNativeImage: allow overriding attributes
Date: Sat, 18 Feb 2023 11:22:06 +0000
Message-ID: <216855.c1435646811@nixpkgs.nixlore.dev>
In-Reply-To: <216855@nixpkgs.nixlore.dev>
References: <216855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216855#issuecomment-1435646811
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe the issue is in the jar ? args.src part. Because if I look at the input derivation:

I don't know if much can be done about it unless we complicate `buildGraalvmNativeImage` a lot. You are supposed to override `jar` too in those cases, kinda like you need to override `version` and `src` in the normal `stdenv.mkDerivation`.
