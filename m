From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: make sure to not mix python versions
Date: Thu, 09 Feb 2023 10:24:00 +0000
Message-ID: <190560.c1423954738@nixpkgs.nixlore.dev>
In-Reply-To: <190560@nixpkgs.nixlore.dev>
References: <190560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190560#issuecomment-1423954738
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks cross compilation, because `python3Packages.${attr}` is spliced, but `python3.pkgs.${attr}` is not spliced. How should we fix it here?
