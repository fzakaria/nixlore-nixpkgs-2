From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform: importCargoLock may accept lockText instead of lockFile as a param
Date: Sun, 30 May 2021 15:47:32 +0000
Message-ID: <124961.c851020145@nixpkgs.nixlore.dev>
In-Reply-To: <124961@nixpkgs.nixlore.dev>
References: <124961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124961#issuecomment-851020145
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In this case, the generated integrated lock file is still a file in nixpkgs. We can just `readFile` without IFD. Why is `lockText` required?

We have to split the combined lock file into individual ones anyway.
