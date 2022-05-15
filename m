From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Don't allow user paths in `linkFarm`
Date: Sun, 15 May 2022 17:46:32 +0000
Message-ID: <172569.r973200120@nixpkgs.nixlore.dev>
In-Reply-To: <172569@nixpkgs.nixlore.dev>
References: <172569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172569#pullrequestreview-973200120
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`storePath` is forbidden for flake evals. this patch would break flakes that use `linkFarm`. it seems preferrable to just pull paths into the store as we suggested in the other pr instead of forcing all paths to be in the store to begin with.
