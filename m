From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bash_5 fails on hydra but succeeds locally
Date: Sat, 20 Mar 2021 20:59:06 +0000
Message-ID: <115177.c803462374@nixpkgs.nixlore.dev>
In-Reply-To: <115177@nixpkgs.nixlore.dev>
References: <115177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115177#issuecomment-803462374
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I suspect it might complicate bootstrapping if we add those dependencies here.  Note that the patch fixes both of the files equally, so it should be just a timestamp issue.  🤔 perhaps just swap the two parts inside each patch, so that `configure` is patched after `configure.ac`?
