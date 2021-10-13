From: "waldheinz" <waldheinz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prometheus-node-exporter systemd collector is broken in unstable
Date: Wed, 13 Oct 2021 14:09:33 +0000
Message-ID: <141322.c942346244@nixpkgs.nixlore.dev>
In-Reply-To: <141322@nixpkgs.nixlore.dev>
References: <141322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141322#issuecomment-942346244
X-GitHub-Login: waldheinz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I bisected `nixpkgs` and indeed it's https://github.com/NixOS/nixpkgs/pull/133189 which caused the trouble.
