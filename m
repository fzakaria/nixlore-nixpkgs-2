From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zellij: 0.20.1 -> 0.21.0
Date: Tue, 30 Nov 2021 16:31:32 +0000
Message-ID: <147934.c982804964@nixpkgs.nixlore.dev>
In-Reply-To: <147934@nixpkgs.nixlore.dev>
References: <147934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147934#issuecomment-982804964
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The docs read the vendored Cargo.lock file from the nixpkgs repo. Right now you are trying to reach a file from src which isn't available at eval time and will only be there after the build started. I think we want to go back to the cargoSha256.
