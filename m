From: "GenericNerdyUsername" <GenericNerdyUsername@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchzip: don't error out if the directory inside the archive starts with a "."
Date: Tue, 18 Oct 2022 14:41:03 +0000
Message-ID: <191355.c1282506564@nixpkgs.nixlore.dev>
In-Reply-To: <191355@nixpkgs.nixlore.dev>
References: <191355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191355#issuecomment-1282506564
X-GitHub-Login: GenericNerdyUsername
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I included your suggestion for the test case and replaced `echo *` with `ls -A`.
