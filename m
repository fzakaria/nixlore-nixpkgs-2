From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kanidm: 1.1.0-alpha.9 -> 1.1.0-alpha.10
Date: Mon, 21 Nov 2022 07:56:22 +0000
Message-ID: <200354.c1321608047@nixpkgs.nixlore.dev>
In-Reply-To: <200354@nixpkgs.nixlore.dev>
References: <200354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200354#issuecomment-1321608047
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As it’s a breaking change, I suggest that we wait until after the 22.11 branch-off today.
For the release notes, maybe this?
```
- `kanidm` has been updated to 1.1.0-alpha.10 and now requires a tls certificate and key. It will always start an https and – if enabled – an ldaps server.
```
