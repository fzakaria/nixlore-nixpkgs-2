From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 101: pjsip-2.10: 1 advisory [6.8]
Date: Tue, 04 May 2021 10:49:32 +0000
Message-ID: <120406.c831850498@nixpkgs.nixlore.dev>
In-Reply-To: <120406@nixpkgs.nixlore.dev>
References: <120406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120406#issuecomment-831850498
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The CVE has been addressed in pjsip-2.10.

The problem is with the dependencies. For example, ring-daemon applies a ton of patches for pjsip-2.10. I think only they would know which patches don't apply anymore.
