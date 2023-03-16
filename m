From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.eamodio.gitlens: 2023.2.2804 -> 2023.3.1505
Date: Thu, 16 Mar 2023 08:32:48 +0000
Message-ID: <221293.c1471519737@nixpkgs.nixlore.dev>
In-Reply-To: <221293@nixpkgs.nixlore.dev>
References: <221293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221293#issuecomment-1471519737
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for looking into this @austinbutler! Unfortunately, the VS Code marketplace (https://marketplace.visualstudio.com/items?itemName=eamodio.gitlens) doesn't make the distinction between the two and only lists very recent releases. However, the GitHub releases section of GitLens (https://github.com/gitkraken/vscode-gitlens/releases) seems to list stable versions (with a different versioning scheme) and even provides `.vsix` files. The version numbers provided on GitHub are valid version numbers, when downloading from the VS Code marketplace. I'll open a PR switching GitLens to the latest stable release.
