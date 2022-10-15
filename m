From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] singularity: fix defaultPath and reflect upstream changes
Date: Sat, 15 Oct 2022 15:01:06 +0000
Message-ID: <158486.c1279762406@nixpkgs.nixlore.dev>
In-Reply-To: <158486@nixpkgs.nixlore.dev>
References: <158486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486#issuecomment-1279762406
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reminding. By the way, is there a way to automate the update for such packages?

> it's (the contents of) a shell script to run as root. Interface is modelled off dockerTools.

What's the use case of `runAsRoot` really? Is that somthing that goes to [the `%setup` session](https://apptainer.org/docs/user/1.1/definition_files.html#setup) in a Singularity / Apptainer definition file?
