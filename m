From: "ehllie" <ehllie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nest-cli: repackage using buildNpmPackage
Date: Fri, 05 May 2023 20:09:36 +0000
Message-ID: <229692.c1536724058@nixpkgs.nixlore.dev>
In-Reply-To: <229692@nixpkgs.nixlore.dev>
References: <229692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229692#issuecomment-1536724058
X-GitHub-Login: ehllie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please rebase and add an alias

I have done that, but I have an issue I pointed out here https://github.com/NixOS/nixpkgs/pull/229639#discussion_r1186458746. As it stands `nodePackages.@nestjs/cli` does not evaluate because it shadows the package in `node-packages.nix`, which I would like to avoid having to manually edit or re generate.
