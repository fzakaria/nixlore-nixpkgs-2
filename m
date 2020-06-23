From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tokei: 11.2.1 -> 12.0.3
Date: Tue, 23 Jun 2020 02:28:07 +0000
Message-ID: <91298.c647868298@nixpkgs.nixlore.dev>
In-Reply-To: <91298@nixpkgs.nixlore.dev>
References: <91298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91298#issuecomment-647868298
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the `cargo test` step is overwriting the binary, and that step doesn't seem to include the feature flags for some reason.
