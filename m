From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildCargoPackage fails when a dependency uses `[workspace.dependencies]`
Date: Wed, 18 Jan 2023 00:53:29 +0000
Message-ID: <202762.c1386303201@nixpkgs.nixlore.dev>
In-Reply-To: <202762@nixpkgs.nixlore.dev>
References: <202762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202762#issuecomment-1386303201
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a workaround, you can patch away the workspace dependency feature from the Cargo.toml inside the vendor dir
