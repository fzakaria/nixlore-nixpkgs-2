From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.mkDerivation: only set mainProgram if isExecutable
Date: Wed, 27 Jul 2022 09:39:24 +0000
Message-ID: <172094.c1196499833@nixpkgs.nixlore.dev>
In-Reply-To: <172094@nixpkgs.nixlore.dev>
References: <172094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172094#issuecomment-1196499833
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thinking now that it's probably better to add a check that `mainProgram` exists to `fixupPhase` which would be reliable. The whole updating the generated metadata deal is a bit tricky…
