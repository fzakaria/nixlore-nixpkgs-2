From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools: use makeOverridable for buildImage family of functions
Date: Wed, 11 Jan 2023 09:05:42 +0000
Message-ID: <208944.r1243523201@nixpkgs.nixlore.dev>
In-Reply-To: <208944@nixpkgs.nixlore.dev>
References: <208944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208944#pullrequestreview-1243523201
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not really familiar with the override mecanism, but this looks legit to me.

I think we should do it on all `buildImage*` functions: it's missing for the `buildImageWithNixDB`.
