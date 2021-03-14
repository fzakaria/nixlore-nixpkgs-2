From: "alexherbo2" <alexherbo2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kakoune.cr: init at unstable-2021-04-30
Date: Sun, 14 Mar 2021 16:25:02 +0000
Message-ID: <115011.c798935943@nixpkgs.nixlore.dev>
In-Reply-To: <115011@nixpkgs.nixlore.dev>
References: <115011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115011#issuecomment-798935943
X-GitHub-Login: alexherbo2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@loewenheim It is important to copy the whole `bin` and `share` directories to `$out`, as `kcr` will look in `share`.
