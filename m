From: "mdevlamynck" <mdevlamynck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unpfs: fix build
Date: Fri, 05 Nov 2021 17:46:36 +0000
Message-ID: <144755.c962093677@nixpkgs.nixlore.dev>
In-Reply-To: <144755@nixpkgs.nixlore.dev>
References: <144755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144755#issuecomment-962093677
X-GitHub-Login: mdevlamynck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does the `cargoSha256` include the package version? That's the only change I made. If so I'll update it but I would like to be sure.

Edit: After a quick test It seems to be the case, I'm updating the PR.
