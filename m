From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: podman: container dns not resolving
Date: Mon, 26 Oct 2026 16:07:09 +0000
Message-ID: <226365.c6420850812@nixpkgs.nixlore.dev>
In-Reply-To: <226365@nixpkgs.nixlore.dev>
References: <226365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226365#issuecomment-6420850812
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should be fixed by https://github.com/NixOS/nixpkgs/pull/566901
The custom wildcard firewall rules are no longer required and `virtualisation.podman.dns` should be used instead.
