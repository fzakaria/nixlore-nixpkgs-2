From: "Quelklef" <Quelklef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add filterFiles to lib and lib.sources
Date: Mon, 24 Oct 2022 17:31:30 +0000
Message-ID: <188301.c1289362380@nixpkgs.nixlore.dev>
In-Reply-To: <188301@nixpkgs.nixlore.dev>
References: <188301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188301#issuecomment-1289362380
X-GitHub-Login: Quelklef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Relative paths also improves purity, since strictly speaking otherwise one can write a filter over e.g. `startsWith "/home/quelklef/"`)
