From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] coreutils: 9.1 -> 9.3 and re-enable hole seeking on Darwin
Date: Fri, 11 Aug 2023 17:42:26 +0000
Message-ID: <222314.c1675154086@nixpkgs.nixlore.dev>
In-Reply-To: <222314@nixpkgs.nixlore.dev>
References: <222314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222314#issuecomment-1675154086
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's unclear, using `strace` it looks like version 9.1 on my kernel handles the response from `copy_file_range` more gracefully instead of dying or skipping the call completely.
