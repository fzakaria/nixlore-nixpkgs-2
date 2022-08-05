From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: didyoumean: 1.1.0 -> 1.1.3
Date: Fri, 05 Aug 2022 05:22:09 +0000
Message-ID: <184088.c1206054609@nixpkgs.nixlore.dev>
In-Reply-To: <184088@nixpkgs.nixlore.dev>
References: <184088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/184088#issuecomment-1206054609
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`installShellFiles` needs to be in the attrset at the top of the file for you to be able to use it.
