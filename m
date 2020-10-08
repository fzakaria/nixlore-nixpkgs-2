From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] find-cursor: init at 1.6
Date: Thu, 08 Oct 2020 15:19:24 +0000
Message-ID: <100002.r504893725@nixpkgs.nixlore.dev>
In-Reply-To: <100002@nixpkgs.nixlore.dev>
References: <100002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100002#pullrequestreview-504893725
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

A few more nits, otherwise LGTM :+1: 

Formatting is still a bit weird, could you run `nixpkgs-fmt` on the derivation? (`nix run nixpkgs.nixpkgs-fmt -c nixpkgs-fmt pkgs/tools/X11/find-cursor/default.nix`

Also, commits should be squashed.
