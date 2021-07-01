From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: keycloak module cannot be built
Date: Thu, 01 Jul 2021 11:29:13 +0000
Message-ID: <128757.c872164964@nixpkgs.nixlore.dev>
In-Reply-To: <128757@nixpkgs.nixlore.dev>
References: <128757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128757#issuecomment-872164964
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, okay. Then there might be something strange going on in your keycloak config or you hit a temporary build failure for some reason. The builder starts a fresh keycloak instance and waits for it to boot fully, then runs a generated jboss script to apply the declared configuration.
