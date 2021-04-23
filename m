From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Fri, 23 Apr 2021 00:33:27 +0000
Message-ID: <119398.c825289568@nixpkgs.nixlore.dev>
In-Reply-To: <119398@nixpkgs.nixlore.dev>
References: <119398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119398#issuecomment-825289568
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eval fails because scandir was marked python2-only in 24896293e40 (even though it doesn't appear to be?).

~~EDIT: Opened a revert PR: https://github.com/NixOS/nixpkgs/pull/120302.~~

EDIT2: https://github.com/NixOS/nixpkgs/pull/120303
