From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add NixOS desktop VM tests for "nixos-rebuild switch"
Date: Mon, 22 Nov 2021 20:33:24 +0000
Message-ID: <146809.c975896026@nixpkgs.nixlore.dev>
In-Reply-To: <146809@nixpkgs.nixlore.dev>
References: <146809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146809#issuecomment-975896026
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have some tests that perform `nixos-rebuild switch` commands, such as

 - installer
 - specialisation
 - switch-test
 
Of course, more tests are welcome, as are subtests in existing service tests that test switch behavior.

UPDATE: Made the title more specific
