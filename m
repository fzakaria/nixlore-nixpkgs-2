From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/octoprint: add package option
Date: Fri, 06 Aug 2021 21:43:01 +0000
Message-ID: <132910.c894533916@nixpkgs.nixlore.dev>
In-Reply-To: <132910@nixpkgs.nixlore.dev>
References: <132910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132910#issuecomment-894533916
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, most of the other modules have this option, so standardizing this one is an improvement, IMO. Also, that probably wouldn't occur to the new NixOS user without looking at the code. To iterate on that, I **did** look at the code and it didn't occur to me to do that. Also being able to easily switch out packages on the fly, say you have multiple flake inputs, this was my use case, without having to edit the override is helpful.
