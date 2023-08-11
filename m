From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openjdk[17,18,19,20]: add zulu javaFx on darwin
Date: Fri, 11 Aug 2023 19:49:34 +0000
Message-ID: <248575.c1675290207@nixpkgs.nixlore.dev>
In-Reply-To: <248575@nixpkgs.nixlore.dev>
References: <248575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248575#issuecomment-1675290207
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you please rebase this PR on staging(-next)? This could have a merge conflict with #247248 there.

In the meantime, I suppose the affected packages should have overrides like `lib.optionalAttrs stdenv.isLinux { enableJavaFX = true; }`.
