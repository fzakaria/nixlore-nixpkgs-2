From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] go_1_16: backport to release-20.09
Date: Thu, 18 Mar 2021 22:01:27 +0000
Message-ID: <116665.c802334461@nixpkgs.nixlore.dev>
In-Reply-To: <116665@nixpkgs.nixlore.dev>
References: <116665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116665#issuecomment-802334461
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why not pull it as an overlay from unstable?

Just convenience. Telling colleagues they've all got to set up a particular overlay to get a set of software running is annoying, when working with pinned setups it's a bit painful having to throw around multiple nixpkgs. And instead I can smooth off this sharp corner, saving the next person who hits this the bother of thinking about it.
