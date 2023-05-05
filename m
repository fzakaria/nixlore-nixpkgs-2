From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zstd is pulling gcc as a runtime dependency causing curl package to be bigger than needed
Date: Fri, 05 May 2023 21:16:34 +0000
Message-ID: <229921.c1536790271@nixpkgs.nixlore.dev>
In-Reply-To: <229921@nixpkgs.nixlore.dev>
References: <229921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229921#issuecomment-1536790271
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the default outputsToInstall is bin and man

you have to do `curl.all` with the old cli or `curl^*` with the new cli
