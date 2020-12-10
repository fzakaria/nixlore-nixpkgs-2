From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mongodb: fix running initialScript without a set root password
Date: Thu, 10 Dec 2020 22:41:47 +0000
Message-ID: <99037.c742846117@nixpkgs.nixlore.dev>
In-Reply-To: <99037@nixpkgs.nixlore.dev>
References: <99037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99037#issuecomment-742846117
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could somebody please just check the diff as this removes inserting a null value which should not make things worse. I would really like to get this merged.
