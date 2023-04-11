From: "ehllie" <ehllie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.volar: init at 1.6.3
Date: Tue, 11 Apr 2023 12:34:52 +0000
Message-ID: <190921.c1503246722@nixpkgs.nixlore.dev>
In-Reply-To: <190921@nixpkgs.nixlore.dev>
References: <190921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190921#issuecomment-1503246722
X-GitHub-Login: ehllie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The path in `rust-analyzer-build-deps` was pointing to a no longer existing path, so I updated it to be able to run the `generate.sh` script.
