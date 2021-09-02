From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module Request: innernet (open-source, Rust, tailscale-alternative)
Date: Thu, 02 Sep 2021 14:46:49 +0000
Message-ID: <118005.c911766246@nixpkgs.nixlore.dev>
In-Reply-To: <118005@nixpkgs.nixlore.dev>
References: <118005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118005#issuecomment-911766246
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It isn't the worst to include the module as-is before supporting the declarative peers/CIDRs. I gave it a quick test and it seems to function as expected. The peers/CIDRS themselves are in a relatively simple sqlite format. An option would be to declare the entire network+associations and insert them in runCommand. The db would then be in read-only mode unless one selects an option to point it at an impure path outside of the nix store.
