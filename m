From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: improve docs on how to upgrade
Date: Thu, 09 Dec 2021 21:52:13 +0000
Message-ID: <149013.c990311412@nixpkgs.nixlore.dev>
In-Reply-To: <149013@nixpkgs.nixlore.dev>
References: <149013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149013#issuecomment-990311412
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, nice!

Can you maybe make explicit in which directory to run the two scripts at the end?

I really wished we could make this still easier to deploy for users. e.g. have a `pkg.postgres_12_to_13_migration` to install? We can probably auto-generate those from the versions of the available postgres packages?
