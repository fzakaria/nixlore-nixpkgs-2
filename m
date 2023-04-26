From: "VirgilSurin" <VirgilSurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] jetbrains: add plugin support
Date: Wed, 26 Apr 2023 11:48:35 +0000
Message-ID: <223593.c1523283963@nixpkgs.nixlore.dev>
In-Reply-To: <223593@nixpkgs.nixlore.dev>
References: <223593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223593#issuecomment-1523283963
X-GitHub-Login: VirgilSurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > or maybe theres a duplicate entry in configuration.nix?
> 
> You are absolutely right!
> 
> ```
> jetbrains.clion
> (jetbrains.plugins.addPlugins jetbrains.clion [ "github-copilot" ])
> ```
> 
> I thought the plugins part was just for the plugins and I thought everything was ok because I got the errors for wrong plugin names and so on. After removing the "jetbrains.clion", github copilot worked great! You are a genius! Thank you very much!
> 
> I wonder if that could be done for other jetbrains IDEs, like phpstorm too! sweat_smile (pleading look) Or does this PR already do this! I'll try!

Hello, I am trying to setup copilot for InteliJ and Pycharm but somehow adapting this does not work.
I have the following error : 
`error: attribute 'plugins' missing`

I do not understand why as I did the same as you. Did you encounter this error ?
