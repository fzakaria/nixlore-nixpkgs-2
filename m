From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: coqPackages.VST lacks IO theories
Date: Fri, 23 Jul 2021 09:27:12 +0000
Message-ID: <131203.c885514770@nixpkgs.nixlore.dev>
In-Reply-To: <131203@nixpkgs.nixlore.dev>
References: <131203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131203#issuecomment-885514770
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you sure about the expected behavior?

Reading the [Makefile](https://github.com/PrincetonUniversity/VST/blob/v2.8/Makefile#L445) I cannot find any reference to the `io_events` module.
