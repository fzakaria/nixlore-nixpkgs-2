From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildGoModule: support Go workspaces (or introduce buildGoWorkspace?)
Date: Sat, 26 Nov 2022 12:29:55 +0000
Message-ID: <203039.c1328038065@nixpkgs.nixlore.dev>
In-Reply-To: <203039@nixpkgs.nixlore.dev>
References: <203039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203039#issuecomment-1328038065
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sorry, misread the source; but you piqued my interest and `proxyVendor = true;` made it work. should we document this better?

meta question, why is `proxyVendor ? true` not default?
