From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keycloak: 17.0.1 -> 18.0.0
Date: Mon, 02 May 2022 17:48:35 +0000
Message-ID: <171066.c1115171141@nixpkgs.nixlore.dev>
In-Reply-To: <171066@nixpkgs.nixlore.dev>
References: <171066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171066#issuecomment-1115171141
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The way the database port is configured changed in a backwards incompatible way in Keycloak 18: https://github.com/keycloak/keycloak/commit/7811f3721a2992739ffa24b855f5772d5a009df5. I have a fix you can pull in here: https://github.com/talyz/nixpkgs/commit/63e5826ac894f6e3b33d68c1c0615bace6bb2b80. With it, all tests pass for me.
