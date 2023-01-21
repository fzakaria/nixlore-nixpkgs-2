From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove empty go vendor hashes
Date: Sat, 21 Jan 2023 23:17:18 +0000
Message-ID: <211962.c1399351902@nixpkgs.nixlore.dev>
In-Reply-To: <211962@nixpkgs.nixlore.dev>
References: <211962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211962#issuecomment-1399351902
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As it's a FOD it's only going to error when the hash changes which seems fine? Don't see that we should let people re-add empty hashes?

This is the case for nixpkgs, but there might be out of tree setups that don't actively cache that might be broken by this
