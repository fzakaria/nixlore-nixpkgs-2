From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Steam native remove
Date: Sat, 05 Mar 2022 01:32:51 +0000
Message-ID: <161997.c1059642623@nixpkgs.nixlore.dev>
In-Reply-To: <161997@nixpkgs.nixlore.dev>
References: <161997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161997#issuecomment-1059642623
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still a bit uncertain about all of those packages added in this PR. Do we really need them?

I guess closure size isn't really a concern with Steam (only went up by a few %) but it's not ideal either.

I'd be fine with removing nm098 and leaving things as they are until we strip away our steamrt where we'll have to re-evaluate all of these dependencies anyways.
