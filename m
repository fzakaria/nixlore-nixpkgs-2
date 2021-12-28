From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: basename of writeFile does not equal passed name
Date: Tue, 28 Dec 2021 11:07:14 +0000
Message-ID: <147769.c1002023747@nixpkgs.nixlore.dev>
In-Reply-To: <147769@nixpkgs.nixlore.dev>
References: <147769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147769#issuecomment-1002023747
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, but that returns the directory, not the file. `writeText` should support this too.
