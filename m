From: "afwlehmann" <afwlehmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spacevim does not read global config when started from any directory other than $HOME
Date: Fri, 15 Oct 2021 07:04:41 +0000
Message-ID: <141626.c944051709@nixpkgs.nixlore.dev>
In-Reply-To: <141626@nixpkgs.nixlore.dev>
References: <141626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141626#issuecomment-944051709
X-GitHub-Login: afwlehmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fzakaria Thanks for the heads-up. So indeed the behaviour is as expected (only not so easy to spot ;-)). If I understand correctly, then opposite to what I thought before, `spacevim` interprets my config as _project-specific_ configuration which overrides the global configuration, which explains the directory-specific behaviour. I guess we can safely close this issue then and I need to come up with a custom derivation for my use-case. Thanks again for explaining.
