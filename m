From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vimPlugins: update and add new ones
Date: Tue, 11 Apr 2023 16:28:51 +0000
Message-ID: <225767.c1503726281@nixpkgs.nixlore.dev>
In-Reply-To: <225767@nixpkgs.nixlore.dev>
References: <225767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225767#issuecomment-1503726281
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

could you revert the vim-clap update? It is failing due to outdated vendor hash and https://github.com/NixOS/nixpkgs/commit/4329de1264ecb7cca8709dc1984b86beb11bcc4e, I am working to move this out of the batch updates.
