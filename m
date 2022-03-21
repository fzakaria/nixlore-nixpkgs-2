From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: add libstdc++.so.6 dep for tree-sitter
Date: Mon, 21 Mar 2022 10:52:27 +0000
Message-ID: <147658.c1073750345@nixpkgs.nixlore.dev>
In-Reply-To: <147658@nixpkgs.nixlore.dev>
References: <147658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147658#issuecomment-1073750345
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Above I suggested to have this as opt-in, and it was so before https://github.com/NixOS/nixpkgs/pull/147658#pullrequestreview-852384003, why not revert the change to that state instead, so those who want to have this can just set the parameter?

I agree with @teto and also don't think this should be the default (see the discussion above)
