From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python's ctypes broken on macOS Big Sur
Date: Mon, 08 Mar 2021 15:06:37 +0000
Message-ID: <105038.c792816931@nixpkgs.nixlore.dev>
In-Reply-To: <105038@nixpkgs.nixlore.dev>
References: <105038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105038#issuecomment-792816931
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@groodt, #105026 tracks Apple Silicon support. I will be working towards tracking the status of macOS support.

There is a great deal of friction between supporting the broadest possible userbase, which requires a stdenv based on the oldest practical Apple SDK and supporting new software which requires newer versions of the SDK.
