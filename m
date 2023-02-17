From: "hw-lunemann" <hw-lunemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: mangohud stopped working with soldier runtime beta
Date: Fri, 17 Feb 2023 14:46:35 +0000
Message-ID: <213366.c1434747939@nixpkgs.nixlore.dev>
In-Reply-To: <213366@nixpkgs.nixlore.dev>
References: <213366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213366#issuecomment-1434747939
X-GitHub-Login: hw-lunemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it's [`libelf.so.0`](https://github.com/NixOS/nixpkgs/blob/3eb7e88e736b149c1d4e9b294afc31bbde42b556/pkgs/development/libraries/mesa/default.nix#L214). 
Shall I open a pull request to include `elfutils`/`libelf.so.1`?
