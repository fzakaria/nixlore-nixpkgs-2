From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sublime4: Reintroduce libredirect to fix pkexec invocations
Date: Sun, 23 May 2021 15:07:29 +0000
Message-ID: <124160.c846577840@nixpkgs.nixlore.dev>
In-Reply-To: <124160@nixpkgs.nixlore.dev>
References: <124160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124160#issuecomment-846577840
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue typically occurs when `git` is built against different `libc` than `libredirect`. It also happens with opening URLs (through context menu) or with `git` commands used by actions in Sublime Merge.

See also https://github.com/NixOS/nixpkgs/issues/73077#issuecomment-552059309
