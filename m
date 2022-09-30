From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gimp: fix build on aarch64-darwin
Date: Fri, 30 Sep 2022 22:48:47 +0000
Message-ID: <193680.c1264111223@nixpkgs.nixlore.dev>
In-Reply-To: <193680@nixpkgs.nixlore.dev>
References: <193680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193680#issuecomment-1264111223
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abathur I added a patch that fixes scandir on darwin, following https://github.com/NixOS/nixpkgs/issues/156807#issuecomment-1263981117 (yes, exactly the same comment). This should ensure that no misbehavior would occur at runtime.
