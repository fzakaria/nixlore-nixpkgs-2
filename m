From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: feroxbuster does not work, looks for files in /usr/share
Date: Thu, 22 Jun 2023 10:26:38 +0000
Message-ID: <238139.c1602396180@nixpkgs.nixlore.dev>
In-Reply-To: <238139@nixpkgs.nixlore.dev>
References: <238139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238139#issuecomment-1602396180
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently SecLists is not available in Nixpkgs, thus it's required to use `-w` to specify the wordlist.
