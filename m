From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add stdenv.isAarchDarwin
Date: Fri, 10 Feb 2023 19:17:18 +0000
Message-ID: <215685.c1426232458@nixpkgs.nixlore.dev>
In-Reply-To: <215685@nixpkgs.nixlore.dev>
References: <215685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215685#issuecomment-1426232458
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you need to check for one specific system, why not simply `stdenv.system == "aarch64-darwin"`? The reason `.isDarwin` etc. exist is to cover multiple systems that should all be handled the same.
