From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden: 1.23.0 -> 1.23.1
Date: Sat, 05 Dec 2020 17:23:40 +0000
Message-ID: <105850.c739323829@nixpkgs.nixlore.dev>
In-Reply-To: <105850@nixpkgs.nixlore.dev>
References: <105850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105850#issuecomment-739323829
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Normally, projects are expected to override `prefix` to their own `prefix` in the `pkg-config` variables, see https://www.bassi.io/articles/2018/03/15/pkg-config-and-paths/. Of course that is not possible when the prefix is hardcoded.
