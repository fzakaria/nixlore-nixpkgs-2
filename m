From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform: forward unpack hooks to cargo fetch
Date: Tue, 14 Mar 2023 00:46:28 +0000
Message-ID: <221093.c1467176930@nixpkgs.nixlore.dev>
In-Reply-To: <221093@nixpkgs.nixlore.dev>
References: <221093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221093#issuecomment-1467176930
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> lgtm if rebuild count looks right

Unfortunately, because these are FODs, none would be rebuilt even if the outputs _did_ change. :/
