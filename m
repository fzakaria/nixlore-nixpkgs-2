From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ankisyncd-rs: add package for anki-sync-server-rs
Date: Mon, 03 Apr 2023 10:54:01 +0000
Message-ID: <224366.c1494101978@nixpkgs.nixlore.dev>
In-Reply-To: <224366@nixpkgs.nixlore.dev>
References: <224366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224366#issuecomment-1494101978
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matt-snider 

> Is there a discussion you can link to where this is discussed by the maintainers of anki or ankisyncd?

The most relevant issue upstream I think is this: https://github.com/ankicommunity/anki-sync-server/issues/158
On the other hand, the [rust version](https://github.com/ankicommunity/anki-sync-server-rs/issues/63) got updated already.

I think that's already a quite reasonable argument for using this rust variant, despite it being a breaking change.

The other quite compelling reason for using this is that anki-sync-server is a pain for nixpkgs to package. It's many versions behind, I don't expect anyone to actually update it, and I think switching to the rust one is pragmatic in terms of our own packaging time and effort.
