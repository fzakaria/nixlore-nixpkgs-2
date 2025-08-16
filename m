From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode-extensions: update_installed_exts.sh generates invalid hashes
Date: Sat, 16 Aug 2025 22:21:42 +0000
Message-ID: <197682.c3193939302@nixpkgs.nixlore.dev>
In-Reply-To: <197682@nixpkgs.nixlore.dev>
References: <197682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197682#issuecomment-3193939302
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately the results are still the same. If you do a diff on the different zip files you'll see a mention of targetPlatform being different. I simultaneously got a windows and alpine linux extension on two different, but identical curl invocations. I believe the solution probably still is to smack targetArch onto the url.
