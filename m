From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] go1.16: remove
Date: Tue, 26 Apr 2022 12:12:11 +0000
Message-ID: <168480.c1109718480@nixpkgs.nixlore.dev>
In-Reply-To: <168480@nixpkgs.nixlore.dev>
References: <168480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168480#issuecomment-1109718480
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/ipfs/go-ipfs/pull/8815 for why the currently existing migrations probably won't be updated to support a newer Go version. This means, we either need to keep Go 1.16 or remove the incompatible migrations. In the second case I could write a stub to replace them, which prints some text, explaining the situation.
