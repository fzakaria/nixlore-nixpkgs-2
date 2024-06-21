From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDDM resets selected session type on DE updates
Date: Fri, 21 Jun 2024 05:26:15 +0000
Message-ID: <200942.c2182025190@nixpkgs.nixlore.dev>
In-Reply-To: <200942@nixpkgs.nixlore.dev>
References: <200942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200942#issuecomment-2182025190
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out this is caused by Plasma module [setting a default value for `defaultSession` option](https://github.com/NixOS/nixpkgs/commit/ad20e87e39749f1b6176f06e8d9bbb653738f020), which is [not correct usage of the option](https://github.com/NixOS/nixpkgs/issues/291501#issuecomment-2182024013).
