From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dendrite: always substitute environment variables in config
Date: Mon, 14 Mar 2022 11:46:49 +0000
Message-ID: <164096.c1066688521@nixpkgs.nixlore.dev>
In-Reply-To: <164096@nixpkgs.nixlore.dev>
References: <164096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164096#issuecomment-1066688521
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rather than removing `environmentFile`, we can add an `loadCredential` option.
