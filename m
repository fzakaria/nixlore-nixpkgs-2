From: "cpu" <cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] jetbrains: add plugin support
Date: Tue, 24 Oct 2023 19:55:55 +0000
Message-ID: <223593.c1777934838@nixpkgs.nixlore.dev>
In-Reply-To: <223593@nixpkgs.nixlore.dev>
References: <223593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223593#issuecomment-1777934838
X-GitHub-Login: cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  if the number 17718 is totally arbitrary and whether it's consistent. I'm doing this:
> (jetbrains.plugins.addPlugins jetbrains.clion [ "17718" ])

@wusticality I'm not sure about the documentation question, but you should be able to avoid the magic number by specifying the plugin by name. I'm using the following in my config:

```nix
(jetbrains.plugins.addPlugins jetbrains.clion [ "github-copilot" ])
```
