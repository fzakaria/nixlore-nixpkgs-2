From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aspy-refactor-imports: fix url and darwin test failure
Date: Mon, 23 May 2022 19:30:15 +0000
Message-ID: <174084.c1135060067@nixpkgs.nixlore.dev>
In-Reply-To: <174084@nixpkgs.nixlore.dev>
References: <174084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174084#issuecomment-1135060067
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW this failure is because of macos' case-insensitive filesystem, would be good to leave a comment to that effect lest it look like we're just disabling tests that fail (which defeats the point of them).
