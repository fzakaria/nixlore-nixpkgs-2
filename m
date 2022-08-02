From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jrnl: 2.8.4 -> 3.0.0
Date: Tue, 02 Aug 2022 12:44:52 +0000
Message-ID: <184429.c1202458228@nixpkgs.nixlore.dev>
In-Reply-To: <184429@nixpkgs.nixlore.dev>
References: <184429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184429#issuecomment-1202458228
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > You can check full error log at https://hydra.nixos.org/build/184485353 .
> 
> Maybe just disabling the `bdd` tests them.
> 
> Overriding Python deps in general is a bad idea. It kinda works for `buildPythonApplications`, so it is not totally bad in this particular case. Still, since there are other tests supporting the correctness of the package I don't see too many issue just ignoring the `bdd` tests and running the unit ones.

Okay, will leave a note to once upstream upgrade pytest-bdd requirements we add it to the expression.
