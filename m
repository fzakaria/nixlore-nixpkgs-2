From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustPlatform.buildRustPackage: packages that support cross compilation fail to build on platforms that are cross compilation targets
Date: Tue, 12 May 2026 09:06:15 +0000
Message-ID: <145726.c4428966923@nixpkgs.nixlore.dev>
In-Reply-To: <145726@nixpkgs.nixlore.dev>
References: <145726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145726#issuecomment-4428966923
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm closing this as fixed/unactionable. This is upstream misconfiguration, as mentioned above, and there's no general fix for "upstream has an incorrect `.cargo/config.toml`.

If any package fails to build due to this, please open its own individual build failure issue, or better yet, fixing pull request.
