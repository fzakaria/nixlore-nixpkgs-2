From: "arikgrahl" <arikgrahl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heketi: init at 10.4.1
Date: Thu, 15 Sep 2022 12:51:14 +0000
Message-ID: <191188.c1248059172@nixpkgs.nixlore.dev>
In-Reply-To: <191188@nixpkgs.nixlore.dev>
References: <191188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191188#issuecomment-1248059172
X-GitHub-Login: arikgrahl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you very much for pointing this out.
I am fully aware, that heketi is in a (deep) maintenance status.

I would like to answer your question with a counter question: Why should it *not* be included now?
The Readme you have already quoted, also states

> This means that only critical bugs or security defects are being considered for inclusion by the project maintenance team.

So although the project may get "archived soon", it is neither deprecated nor obsolete.
As your quote has already been expressed, I would not build a new system on it, but that does not change the fact that GlusterFS is still present, especially on bare metal Kubernetes environments.
Since this is an interface for a storage backend, it is to be expected that the software will continue to be used despite maintenance mode.
In my opinion, there is nothing wrong with it, because the integration of security updates is intended.
Such a middleware with a relatively fixed API is also relatively feature-complete, so I would have expected only a limited number of features independent of the maintenance mode.

For the Kubernetes environments with GlusterFS storage, this tool is of great value to me.
I have been using it for years as a Nix package and wanted to share this with the community in the hope that it would be of use to someone else.
