From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] psst: init at 318e069
Date: Mon, 23 Aug 2021 10:30:54 +0000
Message-ID: <134921.c903644684@nixpkgs.nixlore.dev>
In-Reply-To: <134921@nixpkgs.nixlore.dev>
References: <134921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134921#issuecomment-903644684
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tangentially, I resorted to fetchgit since fetchFromGitHub seemingly fails to fetch the minivorbis submodule, even with fetchSubmodules = true. Could somebody reproduce or investigate this?

You need to invalidate the hash.
