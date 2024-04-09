From: "V3ntus" <V3ntus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: wazuh-agent
Date: Tue, 09 Apr 2024 18:30:40 +0000
Message-ID: <230623.c2045839434@nixpkgs.nixlore.dev>
In-Reply-To: <230623@nixpkgs.nixlore.dev>
References: <230623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230623#issuecomment-2045839434
X-GitHub-Login: V3ntus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sjdwhiting That's awesome! Appreciate your efforts.

Yeah I was starting to come to the conclusion that bypassing `install.sh` would be more beneficial than trying to get it to work on Nix. That leaves us with reverse-engineering `install.sh` and adapting its operations to the declarative Nix approach. Big respect to who gets that working.

Aside from building wazuh packages from source, I also considered utilizing the `.deb` package directly (I've seen some Nix packages install with this method), but again, not sure how that would work mapping FHS to non-FHS directories, linking, etc.

I'll check out your fork, I'm excited to see someone else's approach
