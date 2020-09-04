From: "bratorange" <bratorange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unpack-bootstrap-tools.sh fails with exit code 127 because of dos line endings
Date: Fri, 04 Sep 2020 09:31:28 +0000
Message-ID: <97040.c687036802@nixpkgs.nixlore.dev>
In-Reply-To: <97040@nixpkgs.nixlore.dev>
References: <97040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97040#issuecomment-687036802
X-GitHub-Login: bratorange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright I figured out what the Problem was. I had checked out nixpkgs with my old git config so the line endings would be dos-style.
