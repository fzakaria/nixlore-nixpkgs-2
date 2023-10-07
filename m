From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: heimdal (cross-compilation)
Date: Sat, 07 Oct 2023 13:08:15 +0000
Message-ID: <259461.c1751708801@nixpkgs.nixlore.dev>
In-Reply-To: <259461@nixpkgs.nixlore.dev>
References: <259461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259461#issuecomment-1751708801
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like it's completely broken anyway right now regardless of cross-compilation, because it doesn't support OpenSSL 3.0... (without overriding it to use OpenSSL 1.1 which is EOL)

https://github.com/heimdal/heimdal/issues/1005
