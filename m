From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tdlib: 1.6.0 -> 1.6.9
Date: Wed, 28 Oct 2020 20:57:18 +0000
Message-ID: <101948.c718204323@nixpkgs.nixlore.dev>
In-Reply-To: <101948@nixpkgs.nixlore.dev>
References: <101948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101948#issuecomment-718204323
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

maybe you could add a comment to the rev why we are not using v${version} anymore.
replacing the version with the hash results results in nixpkgs-update not being able to update the package automatically.
