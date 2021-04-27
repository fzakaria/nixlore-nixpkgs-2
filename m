From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bisq: init at 1.7.0
Date: Tue, 27 Apr 2021 13:02:22 +0000
Message-ID: <119038.c827589040@nixpkgs.nixlore.dev>
In-Reply-To: <119038@nixpkgs.nixlore.dev>
References: <119038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119038#issuecomment-827589040
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When using `fetchFromGithub`, does the option `fetchLFS` affect the SHA256 of the derivation? If so, that's going to be a problem because the content pulled using Git LFS can change independently from the source code. I'm facing a hash mismatch out of the blue, and I suspect it's because the P2P data that's pulled in using Git LFS has changed.
