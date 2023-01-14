From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dgraph-alpha.service is broken
Date: Sat, 14 Jan 2023 22:30:00 +0000
Message-ID: <210746.c1382950072@nixpkgs.nixlore.dev>
In-Reply-To: <210746@nixpkgs.nixlore.dev>
References: <210746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210746#issuecomment-1382950072
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey thanks for reporting ! I havent run dgraph in a whike unfortunately. I see two things that could potentially help.
Update the version of dgraph to the latest.
Check the output of the command `journalctl -u dgraph-alpha`
There might be additional information in there.
