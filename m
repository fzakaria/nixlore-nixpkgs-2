From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/users-groups: move home dir creation to systemd tmpfiles
Date: Fri, 01 Mar 2024 06:46:24 +0000
Message-ID: <223932.c1972605884@nixpkgs.nixlore.dev>
In-Reply-To: <223932@nixpkgs.nixlore.dev>
References: <223932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223932#issuecomment-1972605884
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jsoo1 Can you rebase on unstable? Personally, I'd prefer to see the PR without the reformat to make it easier to review. I think there are plans to auto-format all of nixpkgs once the nixfmt RFC 166 lands.

@nikstur Is there anything about this PR that would conflict with or need adaptation for the merge of #270727 and its very similar approach to the home directory?
