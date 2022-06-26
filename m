From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/hedgedoc: Do not set StateDirectory to an absolute path"
Date: Sun, 26 Jun 2022 12:00:54 +0000
Message-ID: <179168.c1166510027@nixpkgs.nixlore.dev>
In-Reply-To: <179168@nixpkgs.nixlore.dev>
References: <179168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179168#issuecomment-1166510027
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm I guess the issue is a non existing upload dir? maybe we should add a tmpfilesd rule to create it?
