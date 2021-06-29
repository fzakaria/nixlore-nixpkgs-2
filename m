From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vault-bin: wrap with gawk glibc
Date: Tue, 29 Jun 2021 16:50:44 +0000
Message-ID: <128516.c870758314@nixpkgs.nixlore.dev>
In-Reply-To: <128516@nixpkgs.nixlore.dev>
References: <128516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128516#issuecomment-870758314
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The fact that `vault` relies on `getent` is not new (see [this](https://github.com/serokell/vault-secrets/blob/master/modules/vault-secrets.nix#L201) for example). Did something change, or is this just a general desire for streamlining?

general desire to encapsulate it's dependencies, and not have to rely on any assumptions.
