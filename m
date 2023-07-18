From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] age-plugin-tpm: init at unstable-2023-05-02
Date: Tue, 18 Jul 2023 12:49:06 +0000
Message-ID: <237801.c1640152609@nixpkgs.nixlore.dev>
In-Reply-To: <237801@nixpkgs.nixlore.dev>
References: <237801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237801#issuecomment-1640152609
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can just ask. I'm extremely reachable over email, matrix, IRC and whatever platform. This is a bad reason for packaging experimental software.

Will do next time. 

> Unstable/experimental implies the distro is unstable or experimental, not that the packaged software is.

I am talking about the package's version itself (`unstable-2023-05-02`), a version like that means that this software is in an experimental/unstable state and the source code for it is just the latest commit from its main branch.

> I... think this is bogus. nixpkgs works as a software library and framework. People are using code to interface with the software. There is already code using age for credential encryption in NixOS and if people add tpm = true; to a config they would not be able to figure out the intent of age-plugin-tpm.

I think this can be said about literally anything if users don't read or look up the thing they are about the run on their system.
