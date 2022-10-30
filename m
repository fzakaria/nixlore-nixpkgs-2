From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VeraCrypt is missing dependency `sudo`
Date: Sun, 30 Oct 2022 13:18:41 +0000
Message-ID: <198569.c1296256932@nixpkgs.nixlore.dev>
In-Reply-To: <198569@nixpkgs.nixlore.dev>
References: <198569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198569#issuecomment-1296256932
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding sudo to the dependencies of VeryCrypt won't work as intended, as sudo has to be a suid program.
