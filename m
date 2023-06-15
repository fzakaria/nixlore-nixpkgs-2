From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add vimPlugins.restore-view-vim
Date: Thu, 15 Jun 2023 19:57:34 +0000
Message-ID: <237949.c1593646462@nixpkgs.nixlore.dev>
In-Reply-To: <237949@nixpkgs.nixlore.dev>
References: <237949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237949#issuecomment-1593646462
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you mean rename the package (supply an alias in `vim-plugin-names`)?

Yes

> Out of curiosity, what is the issue with the name, as I notice there are other plugins that have the `something_something.vim` format?

The usual convention is to normalize names to be kebab case. There might be a few of those because it's not strictly enforced
