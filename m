From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/activation: allow quoted values in /etc/os-release
Date: Wed, 09 Mar 2022 02:22:44 +0000
Message-ID: <163320.c1062489205@nixpkgs.nixlore.dev>
In-Reply-To: <163320@nixpkgs.nixlore.dev>
References: <163320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163320#issuecomment-1062489205
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


I understand you have it symlinked to /dev/null and it therefore fails the -f check (presumable -d would work in your case), but what is the actual *reason* for supporting something that points to either a !file or a missing file?
