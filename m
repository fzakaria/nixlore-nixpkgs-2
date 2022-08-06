From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.05] exim: 4.95 -> 4.96
Date: Sat, 06 Aug 2022 21:52:22 +0000
Message-ID: <185487.c1207287995@nixpkgs.nixlore.dev>
In-Reply-To: <185487@nixpkgs.nixlore.dev>
References: <185487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185487#issuecomment-1207287995
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes two security issues, but also breaks compatibility if using `the "allow_insecure_tainted_data" main config option or the "taint" log_selector`
