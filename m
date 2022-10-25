From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aerc: add gawk to build inputs
Date: Tue, 25 Oct 2022 15:37:21 +0000
Message-ID: <197736.c1290761545@nixpkgs.nixlore.dev>
In-Reply-To: <197736@nixpkgs.nixlore.dev>
References: <197736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197736#issuecomment-1290761545
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

does the program shell out to gawk? `buildInputs` usually means libraries to be linked against, for runtime wrapping, you will need to use something like `makeWrapper` + `wrapProgram`
