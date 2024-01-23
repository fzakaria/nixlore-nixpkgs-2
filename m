From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] botan2: refactor
Date: Tue, 23 Jan 2024 12:01:18 +0000
Message-ID: <179301.c1905891809@nixpkgs.nixlore.dev>
In-Reply-To: <179301@nixpkgs.nixlore.dev>
References: <179301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179301#issuecomment-1905891809
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably still have to keep `${lib.optionalString stdenv.hostPlatform.isAarch64 "--cpu=aarch64"}`.
