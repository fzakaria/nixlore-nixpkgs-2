From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] npmHooks.npmConfigHook: add npmRoot option
Date: Mon, 22 May 2023 00:23:47 +0000
Message-ID: <230991.c1556346304@nixpkgs.nixlore.dev>
In-Reply-To: <230991@nixpkgs.nixlore.dev>
References: <230991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230991#issuecomment-1556346304
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think so, all this is meant to do is allow the installation of dependencies (which is arguably the most annoying part without the hook), just like the Rust hooks.

Yeah, but some people may find benefit in using it with `buildNpmPackage` since `sourceRoot` has pretty poor UX

I'm not gonna let it block this PR, though, since this PR blocks other updates. We'll investigate adding `npmRoot` to the other hooks and `fetchNpmDeps` in a follow-up
