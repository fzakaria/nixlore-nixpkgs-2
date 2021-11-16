From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (n)vim plugins building does not work on unstable
Date: Tue, 16 Nov 2021 09:46:38 +0000
Message-ID: <145980.c970098161@nixpkgs.nixlore.dev>
In-Reply-To: <145980@nixpkgs.nixlore.dev>
References: <145980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145980#issuecomment-970098161
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that is caused by `dependencies = with pkgs; [ fzf vimPlugins.fzf-vim ];`, fzf-vim also installs fzf in your vim plugins, you only need `fzf-vim`
