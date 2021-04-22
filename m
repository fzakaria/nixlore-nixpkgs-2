From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3.pkgs.qiling: init at 1.2.3
Date: Thu, 22 Apr 2021 01:12:25 +0000
Message-ID: <120006.c824464444@nixpkgs.nixlore.dev>
In-Reply-To: <120006@nixpkgs.nixlore.dev>
References: <120006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120006#issuecomment-824464444
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

qiling is broken on aarch64 because capstone does not support it (it creates a manylinux2014-x86_64 wheel).
