From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workstyle: 0.2.1
Date: Thu, 22 Apr 2021 19:45:45 +0000
Message-ID: <120247.c825137182@nixpkgs.nixlore.dev>
In-Reply-To: <120247@nixpkgs.nixlore.dev>
References: <120247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120247#issuecomment-825137182
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed vendoring hash mismatch detected by @r-rmcgibbo. I was using this with different Rust version for a while. Guess the latest Rust update on unstable changes the way these hashes are computed.
