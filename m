From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-monitored: init + nixos module
Date: Mon, 17 Nov 2025 15:25:09 +0000
Message-ID: <207108.r3473287160@nixpkgs.nixlore.dev>
In-Reply-To: <207108@nixpkgs.nixlore.dev>
References: <207108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207108#pullrequestreview-3473287160
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM after the following things are addressed:
- rebased
- package moved to use `pkgs/by-name`
- release notes moved to a newer NixOS release
- a latest version from https://github.com/ners/nix-monitored is used

As for the debate of whether it should be included or not, I don't have a final say here, but my personal opinion is that, yes, ultimately it would be way better to improve the upstream nix's UX, but, given how not much at all has happened over the last years in this regard and the state of the entire ecosystem right now (with Determinate Systems doing their own semi-proprietary thing, occasional fights over governance in nixpkgs, etc.) I don't think it's realistic to expect things (regarding UX) to change any time soon.

In the meantime, the issue with UX being underwhelming and nix-output-manager being the de-facto (not perfect but good enough) solution (that I see being used around more and more) is not going anywhere, so instead of waiting for an unknown number of years for improvements that may ultimately never come, I propose to at least introduce this non-perfect opt-in solution that can be deprecated later when (and if) things improve upstream.

P.S.: maybe it might make sense to split this PR in two: first adding the package (less controversial), second adding the module (more controversial).

Reviewed-by: SandaruKasa <SandaruKasa@users.noreply.github.com>
