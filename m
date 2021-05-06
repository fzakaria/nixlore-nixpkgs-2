From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unbound: Coerce all single settings values to lists
Date: Thu, 06 May 2021 00:37:15 +0000
Message-ID: <121864.c833142100@nixpkgs.nixlore.dev>
In-Reply-To: <121864@nixpkgs.nixlore.dev>
References: <121864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121864#issuecomment-833142100
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In this case for example, you could add options for `local-zone` and `local-data` which do the string -> list coercion for their values.
