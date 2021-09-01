From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] meilisearch: 0.9.0 -> 0.21.1
Date: Wed, 01 Sep 2021 12:45:21 +0000
Message-ID: <136353.c910248759@nixpkgs.nixlore.dev>
In-Reply-To: <136353@nixpkgs.nixlore.dev>
References: <136353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136353#issuecomment-910248759
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I realise the mistake. The cargo lock was generated with rust 1.54, but nixpkgs is still on 1.53
I'm going to try to target staging to see if it makes a difference.
