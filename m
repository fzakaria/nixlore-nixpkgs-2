From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: autobrr
Date: Mon, 01 May 2023 18:19:44 +0000
Message-ID: <224560.c1530040986@nixpkgs.nixlore.dev>
In-Reply-To: <224560@nixpkgs.nixlore.dev>
References: <224560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224560#issuecomment-1530040986
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, packaging the web UI from source is ~basically impossible with our current tooling 😕, unless we embed a lockfile.

We could do some magic and extract the web UI from the binaries provided by the project (assuming a tool has been created to extract `go:embed`ded files from binaries), or persuade upstream (hi, @zze0s!) to provide a web UI build along with releases.

...or we could just embed a lockfile.
