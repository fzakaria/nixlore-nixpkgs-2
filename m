From: "lboklin" <lboklin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Request: Veloren
Date: Fri, 04 Dec 2020 14:40:48 +0000
Message-ID: <95226.c738820375@nixpkgs.nixlore.dev>
In-Reply-To: <95226@nixpkgs.nixlore.dev>
References: <95226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95226#issuecomment-738820375
X-GitHub-Login: lboklin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know what it means by `error: assets/voxygen/audio/ambient/wind.ogg: cannot add to the index - missing --add option?
`

There's no `--add` flag for `git lfs checkout`, but that's the command producing the error. I don't really know how this works, tbh. 

I went through the process manually with a local clone of the repo and it worked fine.
