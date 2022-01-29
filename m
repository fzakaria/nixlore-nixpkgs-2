From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix duplicate Django drv
Date: Sat, 29 Jan 2022 12:00:11 +0000
Message-ID: <156520.c1024898072@nixpkgs.nixlore.dev>
In-Reply-To: <156520@nixpkgs.nixlore.dev>
References: <156520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156520#issuecomment-1024898072
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package should use packageOverrides instead, so the override propagates properly everywhere.
