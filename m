From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] JabRef: build from source
Date: Thu, 23 Jun 2022 05:25:40 +0000
Message-ID: <162593.c1163946593@nixpkgs.nixlore.dev>
In-Reply-To: <162593@nixpkgs.nixlore.dev>
References: <162593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162593#issuecomment-1163946593
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I build it again and the hash changed again even with gradle.lockfile. I guess the problem is that snapshot deps are used which are not locked.
