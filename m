From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/charybdis: implement reload functionality
Date: Wed, 01 Dec 2021 12:09:27 +0000
Message-ID: <148082.c983580001@nixpkgs.nixlore.dev>
In-Reply-To: <148082@nixpkgs.nixlore.dev>
References: <148082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148082#issuecomment-983580001
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When there is a new version of this software released with the fix to a new CVE and the user upgrades their server they will continue to run the vulnerable version because the service was never restarted.
