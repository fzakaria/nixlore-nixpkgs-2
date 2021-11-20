From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A call for Darwin maintainers
Date: Sat, 20 Nov 2021 20:22:12 +0000
Message-ID: <145230.c974706589@nixpkgs.nixlore.dev>
In-Reply-To: <145230@nixpkgs.nixlore.dev>
References: <145230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145230#issuecomment-974706589
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have 5 more macs (intel and arm) [running at ofborg as of recently](https://github.com/NixOS/nixos-org-configurations/issues/179), so do use ofborg to test PRs!

I suspect a lot of darwin failures are because a new package was added, it was marked as unix compatible (based on upstream claim) but the package really never built for darwin. It's totally fine if we mark such packages as not supported on darwin. Once ZHF is over, I'd just mark the rest as broken.

In case you work at a company that uses macOS+Nix, I'd kindly ask you to request your company to donate to https://opencollective.com/nix-macos so that we can fix the remaining big blockers that drag down darwin.

Thank you all :heart:
