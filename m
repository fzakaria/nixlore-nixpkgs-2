From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages: GPU-enabled tests
Date: Thu, 19 Oct 2023 08:55:22 +0000
Message-ID: <225912.c1770362514@nixpkgs.nixlore.dev>
In-Reply-To: <225912@nixpkgs.nixlore.dev>
References: <225912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225912#issuecomment-1770362514
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Kiskae AFAIU, to use PCI passthrough in NixOS tests we'd first have to expose devices to the sandbox (e.g. using https://github.com/NixOS/nixpkgs/pull/256230 or `__impureHostDeps`), and then expose them to (one of) the VM(s) running inside the sandbox. Does that sound about correct?
