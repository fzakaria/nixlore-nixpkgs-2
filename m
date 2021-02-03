From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages: regenerate with node2nix 1.9.0
Date: Wed, 03 Feb 2021 18:55:35 +0000
Message-ID: <110813.c772740111@nixpkgs.nixlore.dev>
In-Reply-To: <110813@nixpkgs.nixlore.dev>
References: <110813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110813#issuecomment-772740111
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 I just reverted that change (I did an amend/force push to make sure it won't get into `master` in by accident).

We also briefly encountered that problem with the `vscode-extensions.vadimcn.vscode-lldb` package. It's indirectly caused by `sage` that segfaults in the build process of the plugin. A node package is an indirect dependency of it. Not sure, if there's a direct correlation between them.
