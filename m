From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] keycloak: 21.1.2 -> 22.0.1
Date: Tue, 18 Jul 2023 01:45:05 +0000
Message-ID: <244069.c1639150206@nixpkgs.nixlore.dev>
In-Reply-To: <244069@nixpkgs.nixlore.dev>
References: <244069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244069#issuecomment-1639150206
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The update is incompatible with `keycloak-metrics-spi` thus breaking the tests, see https://github.com/aerogear/keycloak-metrics-spi/pull/169 for upcoming fix.
