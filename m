From: "TredwellGit" <TredwellGit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Kernels 2021-08-18
Date: Wed, 18 Aug 2021 19:14:37 +0000
Message-ID: <134692.c901364516@nixpkgs.nixlore.dev>
In-Reply-To: <134692@nixpkgs.nixlore.dev>
References: <134692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134692#issuecomment-901364516
X-GitHub-Login: TredwellGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Merging this will break hardened. The updater for hardened is broken and I think we should have a discussion about if supporting hardened is worth it. All of the hardened kernels consistently block security updates to the normal kernels thus defeating their purpose and making even those who choose not to use them insecure. People relying on the hardened kernels can and should switch to the normal kernels and we should stop enabling them to make everyone less secure.
