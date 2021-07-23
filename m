From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: coqPackages.VST lacks IO theories
Date: Fri, 23 Jul 2021 10:13:55 +0000
Message-ID: <131203.c885539089@nixpkgs.nixlore.dev>
In-Reply-To: <131203@nixpkgs.nixlore.dev>
References: <131203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131203#issuecomment-885539089
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See how they use wildcards to check if the submodules have been cloned https://github.com/PrincetonUniversity/VST/blob/0d6c15953caff1c97a4416f26272eac578ac6321/Makefile#L269
