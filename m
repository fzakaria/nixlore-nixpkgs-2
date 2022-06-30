From: "kubukoz" <kubukoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scala-cli: add aarch64-darwin to sources
Date: Thu, 30 Jun 2022 19:02:01 +0000
Message-ID: <178711.c1171571521@nixpkgs.nixlore.dev>
In-Reply-To: <178711@nixpkgs.nixlore.dev>
References: <178711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178711#issuecomment-1171571521
X-GitHub-Login: kubukoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure this should've been merged - the x86 binary can be used via an overlay and we don't currently have similar workarounds for packages like `bloop` (similar situation, native image).

(also not sure why GH didn't notify me as a maintainer)
