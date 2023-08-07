From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [next] libgit2_1_6: init at 1.6.4
Date: Mon, 07 Aug 2023 05:58:59 +0000
Message-ID: <247408.c1667233661@nixpkgs.nixlore.dev>
In-Reply-To: <247408@nixpkgs.nixlore.dev>
References: <247408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247408#issuecomment-1667233661
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same with all the other packages in this PR as well, so I assume this PR won't be needed anymore.

gql still fails on [*-darwin](https://hydra.nixos.org/build/230434487) but that probably won't get helped by libgit2 changes  (instead, the Security framework should be provided)
