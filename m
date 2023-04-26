From: "qbit" <qbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: alias vendorSha256 to vendorHash
Date: Wed, 26 Apr 2023 18:22:51 +0000
Message-ID: <225371.c1523861804@nixpkgs.nixlore.dev>
In-Reply-To: <225371@nixpkgs.nixlore.dev>
References: <225371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225371#issuecomment-1523861804
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe a dumb question, but what's the advantage of doing this over a blanket change to `vendorHash`? Is it to avoid issues with stuff in the wild?
