From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/{polkit,systemd-coredump}: guard static gid behind state version
Date: Sun, 26 Feb 2023 03:23:57 +0000
Message-ID: <217785.c1445258703@nixpkgs.nixlore.dev>
In-Reply-To: <217785@nixpkgs.nixlore.dev>
References: <217785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217785#issuecomment-1445258703
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unless we have a final resolution to fully deprecate static uid/gid for systemd-* users, I think having the consistency/aesthetic is beneficial, not worsening. We should not leave these minor frustrations floating forever, and guarding them behind a stateVersion, is what I see as the most appropriate action now.
