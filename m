From: "wusticality" <wusticality@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] jetbrains: add plugin support
Date: Tue, 24 Oct 2023 19:50:26 +0000
Message-ID: <223593.c1777926018@nixpkgs.nixlore.dev>
In-Reply-To: <223593@nixpkgs.nixlore.dev>
References: <223593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223593#issuecomment-1777926018
X-GitHub-Login: wusticality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all, let me say how grateful I am that I found this PR. Having Github Copilot working again is a total godsend.

Apologies for my naiveté, but is this PR the only place where any of this functionality is documented? I'm just wondering if there are instructions elsewhere, and if the number `17718` is totally arbitrary and whether it's consistent. I'm doing this:

```nix
(jetbrains.plugins.addPlugins jetbrains.clion [ "17718" ])
```
