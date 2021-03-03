From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-exts/ms-dotnettools-csharp: Init at 1.23.2
Date: Wed, 03 Mar 2021 19:00:45 +0000
Message-ID: <100181.c789978868@nixpkgs.nixlore.dev>
In-Reply-To: <100181@nixpkgs.nixlore.dev>
References: <100181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100181#issuecomment-789978868
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000: The above `buildInput` issue with automated check is caused by `pkgs/misc/vscode-extensions/vscode-utils.nix` which is not in our current set of files. Should we fix this as part of this PR or leave it for a separate PR?
