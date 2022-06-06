From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] perlPackages: add meta.mainProgram to many packages
Date: Mon, 06 Jun 2022 16:46:53 +0000
Message-ID: <172413.r996882281@nixpkgs.nixlore.dev>
In-Reply-To: <172413@nixpkgs.nixlore.dev>
References: <172413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172413#pullrequestreview-996882281
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi there, the `mainProgram` changes LGTM. 

However, I've had a look at the diff and found a few unrelated changes in `perl-packages.nix`. Mainly:
- Indentation changes
- Changed order of some attributes
- ~Changes to dependencies for `MacPasteboard`~ Was confused by attribute order change :confused: 
- Additional meta (no biggie)

The indentation changes makes it a bit difficult to review what has actually changed, and could cause merge problems imho.
