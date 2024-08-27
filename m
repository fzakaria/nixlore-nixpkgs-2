From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFC42 tracking issue
Date: Tue, 27 Aug 2024 15:55:35 +0000
Message-ID: <144575.c2312946047@nixpkgs.nixlore.dev>
In-Reply-To: <144575@nixpkgs.nixlore.dev>
References: <144575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144575#issuecomment-2312946047
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**virtualisation/xen-dom0.nix** is partially done with #324911. Since the `oxenstored` format isn't standard, I've opted to just map the option definitions to the file in `etc.environment`. I'd appreciate some feedback if there's any way to do it more efficiently. There's still the `xl` configuration left, which is non-trivial and will happen later, alongside a declarative VM builder.
