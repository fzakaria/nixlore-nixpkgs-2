From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-firmware is really big
Date: Sat, 04 Dec 2021 20:34:09 +0000
Message-ID: <148197.c986088908@nixpkgs.nixlore.dev>
In-Reply-To: <148197@nixpkgs.nixlore.dev>
References: <148197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148197#issuecomment-986088908
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat impact on disk size is about this use case:

> A look today revealed it to be over 700M. This is getting to a size that some machine's firmware can't fit it in to the limited available memory when netbooting.

The closure itself, even though it's limited to the derivation itself due to cheesing the use of an FOD, is getting too big for some limited use cases.
