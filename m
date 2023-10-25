From: "GenericNerdyUsername" <GenericNerdyUsername@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] jetbrains: add plugin support
Date: Wed, 25 Oct 2023 15:25:05 +0000
Message-ID: <223593.c1779530782@nixpkgs.nixlore.dev>
In-Reply-To: <223593@nixpkgs.nixlore.dev>
References: <223593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223593#issuecomment-1779530782
X-GitHub-Login: GenericNerdyUsername
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> First of all, let me say how grateful I am that I found this PR. Having Github Copilot working again is a total godsend.
> 
> Apologies for my naiveté, but is this PR the only place where any of this functionality is documented? I'm just wondering if there are instructions elsewhere, and if the number `17718` is totally arbitrary and whether it's consistent. I'm doing this:
> 
> ```nix
> (jetbrains.plugins.addPlugins jetbrains.clion [ "17718" ])
> ```

The number is the plugin ID (the link for the plugin is https://plugins.jetbrains.com/plugin/17718-github-copilot)

I have added some docs (though I really should add them to the manual), but they're waiting to be merged, along with some other stuff, in #259373
