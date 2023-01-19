From: "CobaltCause" <CobaltCause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildCargoPackage fails when a dependency uses `[workspace.dependencies]`
Date: Thu, 19 Jan 2023 22:10:09 +0000
Message-ID: <202762.c1397679318@nixpkgs.nixlore.dev>
In-Reply-To: <202762@nixpkgs.nixlore.dev>
References: <202762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202762#issuecomment-1397679318
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream merged a fix for this recently though of course it'll be a while before it's available in a release: https://github.com/rust-lang/cargo/pull/11414
