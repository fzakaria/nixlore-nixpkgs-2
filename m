From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] singularity: fix defaultPath and reflect upstream changes
Date: Thu, 07 Jul 2022 22:53:09 +0000
Message-ID: <158486.c1178338984@nixpkgs.nixlore.dev>
In-Reply-To: <158486@nixpkgs.nixlore.dev>
References: <158486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486#issuecomment-1178338984
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When trying to make fine grain the `patchShebangs` part, I noticed [`internal/pkg/build/sources`](https://github.com/apptainer/apptainer/tree/main/internal/pkg/build/sources), which seems to contain the prototype of a Singularity / Apptainer "sandbox" (those *.sh). Should we patch their shebangs, too? @jbedo @SomeoneSerge

It looks like the shebangs for those are all /bin/sh so they don't need patching.
