From: "snicket2100" <snicket2100@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lirc: socket activation breaks the first connection
Date: Sun, 16 Apr 2023 16:19:23 +0000
Message-ID: <226499.c1510424435@nixpkgs.nixlore.dev>
In-Reply-To: <226499@nixpkgs.nixlore.dev>
References: <226499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226499#issuecomment-1510424435
X-GitHub-Login: snicket2100
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing socket activation (as in https://github.com/NixOS/nixpkgs/pull/226500) solves that problem so it clearly must be the culprit.
