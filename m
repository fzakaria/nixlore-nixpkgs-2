From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qtwebengine fails to compile on master
Date: Fri, 18 Mar 2022 17:21:52 +0000
Message-ID: <164738.c1072624661@nixpkgs.nixlore.dev>
In-Reply-To: <164738@nixpkgs.nixlore.dev>
References: <164738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164738#issuecomment-1072624661
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't see any errors in the linked log.. but at the end (and in the snippet here) it looks like the compiler was killed (not an error with a clean exit), which suggests: out of memory (OOM) maybe? Those browser(-engine) builds can take a lot, especially if running many jobs at once.
