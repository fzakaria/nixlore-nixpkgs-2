From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.buildRustPackage: support `finalAttrs` style
Date: Wed, 26 Feb 2025 18:23:02 +0000
Message-ID: <194475.c2685852154@nixpkgs.nixlore.dev>
In-Reply-To: <194475@nixpkgs.nixlore.dev>
References: <194475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194475#issuecomment-2685852154
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Status update: #234651 introduced `lib.extendMkDerivation` and #382550 migrated `buildRustPackage` to use it. As a result, this PR is _mostly_ obsolete. However, we still need to be able to override `cargoHash` and similar. From the description of #382550:

> This PR doesn't address the existing overriding issues of the `buildRustPackage` arguments (such as `cargoHash`). They will be addressed in subsequent PRs with the help of `finalAttrs`, just like https://github.com/NixOS/nixpkgs/pull/225051 and https://github.com/NixOS/nixpkgs/issues/379602.
