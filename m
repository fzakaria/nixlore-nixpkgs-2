From: "CobaltCause" <CobaltCause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildCargoPackage fails when a dependency uses `[workspace.dependencies]`
Date: Fri, 22 Dec 2023 22:14:37 +0000
Message-ID: <202762.c1868101838@nixpkgs.nixlore.dev>
In-Reply-To: <202762@nixpkgs.nixlore.dev>
References: <202762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202762#issuecomment-1868101838
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think so. I conducted a little test of my own and using `[workspace.dependencies]` with `buildRustPackage` works now.
