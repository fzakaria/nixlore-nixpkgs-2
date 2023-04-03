From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] haskellPackages: update stackage and hackage
Date: Mon, 03 Apr 2023 11:21:50 +0000
Message-ID: <223827.c1494142891@nixpkgs.nixlore.dev>
In-Reply-To: <223827@nixpkgs.nixlore.dev>
References: <223827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223827#issuecomment-1494142891
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `hercules-ci-agent` will continue to use `cachix` 1.3 for at least a while.
> 
> Domen is looking into issues with how 1.4 interacts with the store db on multi-users systems (a non-standard thing to do), he might want to downgrade `pkgs.cachix` too, or release 1.4.2 with a fix.
> 
> Even with a fix, I am not confident about the new architecture, and I'm working with them and others to improve the situation. For the time being though, I can't afford to lose time on this unnecessary architecture change; that's better spent on a more sustainable solution.

I'll release Cachix 1.4.2 today, if you can wait before merging that would be really great :pray: If not let me know and I'll downgrade it for now.
