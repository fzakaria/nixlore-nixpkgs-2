From: "danielphan2003" <danielphan2003@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anime-downloader: init at 5.0.14
Date: Sun, 05 Jun 2022 13:49:55 +0000
Message-ID: <176331.c1146808458@nixpkgs.nixlore.dev>
In-Reply-To: <176331@nixpkgs.nixlore.dev>
References: <176331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176331#issuecomment-1146808458
X-GitHub-Login: danielphan2003
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should I switch this package **src** from `fetchPypi` to `fetchFromGitHub` so it can get the latest release?

Sure, https://github.com/NixOS/nixpkgs/blob/30c3cc499d4715b050de8f4a39dbf4b8edde7e5c/doc/languages-frameworks/python.section.md#updating-packages-in-bulk allows this.
