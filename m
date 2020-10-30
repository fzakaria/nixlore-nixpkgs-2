From: "mickours" <mickours@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix broken pipe error on docker layer creation
Date: Fri, 30 Oct 2020 14:04:30 +0000
Message-ID: <101403.c719571502@nixpkgs.nixlore.dev>
In-Reply-To: <101403@nixpkgs.nixlore.dev>
References: <101403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101403#issuecomment-719571502
X-GitHub-Login: mickours
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the new patch which only add `-p` option to the `tee` command (no revert). I've tested  it on my servers and works as expected. No more exit 141 errors.
