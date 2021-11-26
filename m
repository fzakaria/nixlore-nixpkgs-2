From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix some nixos-rebuild lints
Date: Fri, 26 Nov 2021 02:44:54 +0000
Message-ID: <147449.r816375609@nixpkgs.nixlore.dev>
In-Reply-To: <147449@nixpkgs.nixlore.dev>
References: <147449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147449#pullrequestreview-816375609
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure if it is worth switching all [ to [[. Also I personally would drop all the optional quotes inside the [[ and would also chain multiple up.

Maybe we should add a style guide entry before changing those to make sure we are all on the same track.
