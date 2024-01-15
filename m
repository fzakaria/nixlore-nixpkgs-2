From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubyPackages.msgpack: drop nonexistent dependency on msgpack
Date: Mon, 15 Jan 2024 05:59:18 +0000
Message-ID: <239168.c1891348497@nixpkgs.nixlore.dev>
In-Reply-To: <239168@nixpkgs.nixlore.dev>
References: <239168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239168#issuecomment-1891348497
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 239168` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- discourse
- discourseAllPlugins

  22 packages built:

- armitage
- fluentd
- gitlab
- gitlab-ee
- gnvim
- lunarvim
- mastodon
- metasploit
- msfpc
- neovide
- neovim
- neovim-qt
- neovim-remote
- neovim-remote.dist
- nvimpager
- rubyPackages.msgpack
- rubyPackages_3_2.msgpack
- rubyPackages_3_3.msgpack
- social-engineer-toolkit
- td
- vimPluginsUpdater
- zammad

discourse is broken on master.
