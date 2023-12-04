From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cudaPackages: support multiple platforms
Date: Mon, 04 Dec 2023 17:13:08 +0000
Message-ID: <256324.c1839103158@nixpkgs.nixlore.dev>
In-Reply-To: <256324@nixpkgs.nixlore.dev>
References: <256324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256324#issuecomment-1839103158
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Moved to separate PRs:

- #272082
- #272084
- #272085
- #272086
- #272091
- #272093

NOTE: I'm unable to move the code gating `saxpy` into a separate PR because its presence depends on `final.cudaVersion` and causes an infinite recursion error :(
