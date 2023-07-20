From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deltachat-desktop: remove noop override
Date: Thu, 20 Jul 2023 18:59:47 +0000
Message-ID: <239666.c1644443964@nixpkgs.nixlore.dev>
In-Reply-To: <239666@nixpkgs.nixlore.dev>
References: <239666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239666#issuecomment-1644443964
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Deltachat-desktop has to be shipped with an exact version of libdeltachat.
Libdeltachat has since been bumped to 1.118, leaving deltachat-desktop with an unsupported version.
