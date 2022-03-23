From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pdfminer: fix missing package version
Date: Wed, 23 Mar 2022 17:18:07 +0000
Message-ID: <165382.c1076596567@nixpkgs.nixlore.dev>
In-Reply-To: <165382@nixpkgs.nixlore.dev>
References: <165382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165382#issuecomment-1076596567
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`diffoscope` and `python310Packages.scancode-toolkit` fail during test phase even before this change and breakage from pdfminer update. For whatever reason `setzer` does build on the same machine on this branch...
