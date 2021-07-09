From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-option: init at <unversioned>
Date: Fri, 09 Jul 2021 06:05:36 +0000
Message-ID: <129696.r702705083@nixpkgs.nixlore.dev>
In-Reply-To: <129696@nixpkgs.nixlore.dev>
References: <129696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129696#pullrequestreview-702705083
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a good idea.

I've done something [similar](https://github.com/NixOS/nixpkgs/pull/122784) with `nixos-install-tools`. That ran into a (solved) complication with tooling rebuilding it because of a dependency on the manual (and all options). Despite its name, `nixos-option` doesn't have such a build dependency, so that problem won't apply here.
