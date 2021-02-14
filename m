From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pytest-check-hook: Split disabledTestFiles on whitespace
Date: Sun, 14 Feb 2021 21:23:57 +0000
Message-ID: <113153.c778844173@nixpkgs.nixlore.dev>
In-Reply-To: <113153@nixpkgs.nixlore.dev>
References: <113153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113153#issuecomment-778844173
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Correct. Also `lib.escapeShellArgs` might be sufficient and easier to work with encoding for this use case.
