From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [WIP] vscode-extensions: support multiple extension registries
Date: Fri, 11 Jun 2021 12:17:33 +0000
Message-ID: <121583.r651618869@nixpkgs.nixlore.dev>
In-Reply-To: <121583@nixpkgs.nixlore.dev>
References: <121583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121583#pullrequestreview-651618869
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm working on the graduation requirements these two moths, so there would be little or no progress on this PR.

No problem.

> In order to keep backward compatibility, extensions from vscode marketplace need to be injected under `vscode-extensions`. 

`vscode-extensions` should be an alias to Microsoft's registry to keep backward compatibility.
`vscode-registries` being the replacement. Other editors will make use of registries as well, eg. Onivim.
Once the new format is well set and communicated to users a decision on warning can be made - but no hurry.

> `pkgs.vscode-extensions.registries.vscode-marketplace.extensions`, which seems to be too long.

Don't worry about paths being too long. It's fine because VSCode is no different from other applications. Users have only to use `with` once. It's fine.

> BTW, is it more preferable to use `registryRef` or `registry-reference`? `registryRefAttrs` or `registry-reference-attrs`?

Why not `extensions`?

@SuperSandro2000 Any preferences on paths and naming here?
