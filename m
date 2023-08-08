From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] emacs: update to 29.1
Date: Tue, 08 Aug 2023 12:28:23 +0000
Message-ID: <247357.c1669519008@nixpkgs.nixlore.dev>
In-Reply-To: <247357@nixpkgs.nixlore.dev>
References: <247357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247357#issuecomment-1669519008
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can someone explain why the doc generation is failing?

#247848 makes usage of `types.string` an error instead of a warning.

Should be fixed by https://github.com/NixOS/nixpkgs/pull/247937
