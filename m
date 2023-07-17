From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] installShellFiles: ensure shell completion has more than 256 bytes
Date: Mon, 17 Jul 2023 17:32:32 +0000
Message-ID: <239587.c1638578485@nixpkgs.nixlore.dev>
In-Reply-To: <239587@nixpkgs.nixlore.dev>
References: <239587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239587#issuecomment-1638578485
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

do we normally catch errors? I hope we do because then we could just check if stdin is empty and abort in that case. If programs output errors on stdout that sounds more like an upstream problem.
