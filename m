From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: keycloak module cannot be built
Date: Wed, 30 Jun 2021 10:58:08 +0000
Message-ID: <128757.c871302042@nixpkgs.nixlore.dev>
In-Reply-To: <128757@nixpkgs.nixlore.dev>
References: <128757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128757#issuecomment-871302042
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not able to reproduce this on master. Can you provide your configuration and the full build output? Also, please try running the keycloak tests (`nix-build '<nixpkgs>' -A keycloak.tests`).
