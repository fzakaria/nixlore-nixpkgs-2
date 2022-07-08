From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] singularity: fix defaultPath and reflect upstream changes
Date: Fri, 08 Jul 2022 13:58:37 +0000
Message-ID: <158486.c1179021531@nixpkgs.nixlore.dev>
In-Reply-To: <158486@nixpkgs.nixlore.dev>
References: <158486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486#issuecomment-1179021531
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I see `singularity` is now actually singularity-ce rather than the branch pre-apptainer fork ...

I'm not sure wdym, right now `singularity` points to `sylabs/singularity` on github, versioned by tags.
I thought there are only two options left: `apptainer/apptainer` and `apptainer/singularity` (end of life, so we shouldn't ship it?)
