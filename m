From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.ninja: export BIN_DIR constant
Date: Mon, 14 Aug 2023 17:04:03 +0000
Message-ID: <248826.c1677717858@nixpkgs.nixlore.dev>
In-Reply-To: <248826@nixpkgs.nixlore.dev>
References: <248826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248826#issuecomment-1677717858
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did not catch this early enough, and https://github.com/NixOS/nixpkgs/pull/246963 broke staging-next in https://github.com/NixOS/nixpkgs/pull/248496. I verify locally that this change fixes the issue there with rapidfuzz. If CI passes, I'm going to merge this to fix that issue.
