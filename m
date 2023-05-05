From: "jfvillablanca" <jfvillablanca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins.kmonad-vim: init at unstable-2022-03-20
Date: Fri, 05 May 2023 10:45:04 +0000
Message-ID: <230022.c1536069439@nixpkgs.nixlore.dev>
In-Reply-To: <230022@nixpkgs.nixlore.dev>
References: <230022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230022#issuecomment-1536069439
X-GitHub-Login: jfvillablanca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> could you post the results of a nixpkgs-review ? when generated.nix is updated it sometimes breaks rust dependant plugins

[Here is a link to the gist](https://gist.github.com/jfvillablanca/d37302fc903c83471ef599a5d7938d5a)

I had to set `NIXPKGS_ALLOW_UNFREE=1` because of the tabnine plugin

and also, there was one plugin that was marked as broken.
`1 package marked as broken and skipped: vimPlugins.csv`
