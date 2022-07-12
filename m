From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim-remote: disable tests
Date: Tue, 12 Jul 2022 21:42:06 +0000
Message-ID: <181190.c1182526867@nixpkgs.nixlore.dev>
In-Reply-To: <181190@nixpkgs.nixlore.dev>
References: <181190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181190#issuecomment-1182526867
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe change to doCheck = !stdenv.isDarwin instead.
