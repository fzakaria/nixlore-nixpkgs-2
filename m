From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cairo-lang: init at 2.0.0
Date: Wed, 28 Jun 2023 20:46:36 +0000
Message-ID: <240400.c1612083741@nixpkgs.nixlore.dev>
In-Reply-To: <240400@nixpkgs.nixlore.dev>
References: <240400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240400#issuecomment-1612083741
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> First of all, the build version is the actual one, also when checking [#236447](https://github.com/NixOS/nixpkgs/pull/236447), it doesn't seem to compile the actual language. This version compiles from source with the latest version.

Could you elaborate on that? What exactly is missing?

> We even tried to run [#236447](https://github.com/NixOS/nixpkgs/pull/236447), but it doesn't even work.

What did you try to do? What command did you run?

> Should we update that package with the correspondent build instructions, or shall we proceed to continue on this package?

If there is something wrong with the existing package, it should be updated. The current PR doesn't actually add package (to `top-level/all-packages.nix`) and has a few other issues. I want to sort out what is the issue with the existing package before more thoroughly reviewing this pull request.
