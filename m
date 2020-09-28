From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs docs for fetchzip don't explain how the hash is calculated.
Date: Mon, 28 Sep 2020 16:57:55 +0000
Message-ID: <98981.c700158875@nixpkgs.nixlore.dev>
In-Reply-To: <98981@nixpkgs.nixlore.dev>
References: <98981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98981#issuecomment-700158875
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note a tangential use case issue for my case [...]

I think many (transitive) use cases for `fetchzip` are when the hash of the archive may not really be stable but hash of the unpacked contents should be (various version control services).
