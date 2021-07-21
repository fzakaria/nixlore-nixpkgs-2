From: "TredwellGit" <TredwellGit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Linux updates 2021-07-20 (CVE-2021-33909)
Date: Wed, 21 Jul 2021 10:21:13 +0000
Message-ID: <130807.c884075280@nixpkgs.nixlore.dev>
In-Reply-To: <130807@nixpkgs.nixlore.dev>
References: <130807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130807#issuecomment-884075280
X-GitHub-Login: TredwellGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hardened depends on upstream Linux, so updating Linux without a corresponding hardened patch breaks packages. I think the hardened patches should be separated or dropped because they block updates for known security vulnerabilities.
