From: "Ashvith10" <Ashvith10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: Improve section on how to use Quicklisp/ASDF/other library manager for `lisp-modules`
Date: Tue, 22 Aug 2023 13:50:32 +0000
Message-ID: <248132.c1688229062@nixpkgs.nixlore.dev>
In-Reply-To: <248132@nixpkgs.nixlore.dev>
References: <248132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248132#issuecomment-1688229062
X-GitHub-Login: Ashvith10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Uthar thanks for helping out with the project, if you could just let me know what I'll have to work on, I'd love to add my own commits. But I'm still not able to grasp why we're creating extensions and adding them in `packages.nix`? `lem-ncurses` and `lem-sdl` should only be exposed to the lem package, right? Wouldn't it be better to create asdf build system under the `default.nix` file?

About the packages, here's what I had in mind - there will be three packages to choose from, lem (which will include both lem-ncurses and lem-sdl), lem-ncurses and lem-sdl. I'd rather that opt-in be provided for users. What do you think?
