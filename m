From: "djanatyn" <djanatyn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snowmachine: move to applications/misc/
Date: Sat, 30 Jan 2021 14:33:24 +0000
Message-ID: <111298.c770221122@nixpkgs.nixlore.dev>
In-Reply-To: <111298@nixpkgs.nixlore.dev>
References: <111298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111298#issuecomment-770221122
X-GitHub-Login: djanatyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The snowmachine package sits in pkgs/applications/ among folders that represent
categories. This commit moves it to a more appropriate place in pkgs/applications/misc/
>
> @djanatyn Your opinion?

Thanks for the catch, I didn't realize I had placed this outside of the normal directory structure! I agree that `pkgs/applications/misc` is a much better spot.

I reviewed the [hierarchy](https://nixos.org/manual/nixpkgs/stable/#sec-hierarchy) in the Nixpkgs manual, and I'll pay more attention to where I'm adding packages in the future.
