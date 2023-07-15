From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitea-actions-runner: 0.1.8 -> 0.2.3
Date: Sat, 15 Jul 2023 10:19:53 +0000
Message-ID: <243539.r1531336863@nixpkgs.nixlore.dev>
In-Reply-To: <243539@nixpkgs.nixlore.dev>
References: <243539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243539#pullrequestreview-1531336863
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Upstream seems to have changed the following `ldflag` from
`"-X gitea.com/gitea/act_runner/internal/pkg/ver.version=${version}"`
to
`"-X gitea.com/gitea/act_runner/internal/pkg/ver.version=v${version}"`
in
https://gitea.com/gitea/act_runner/pulls/201/files#diff-836efb6e25a091dcb4ff8e1dbb2f0be6a5cbf14c

Can you change this as well, please?
(GitHub won't let me comment on the line directly)
