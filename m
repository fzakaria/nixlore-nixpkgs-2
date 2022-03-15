From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDotnetModule: allow fetching dependencies at compile time
Date: Tue, 15 Mar 2022 02:54:16 +0000
Message-ID: <162548.r909600622@nixpkgs.nixlore.dev>
In-Reply-To: <162548@nixpkgs.nixlore.dev>
References: <162548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162548#pullrequestreview-909600622
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Apologies for taking so long to get to this.

This looks great! Other than my minor grammar suggestions, I just have one thing we should discuss: `nuget-to-nix`.

Specifically, I think we should replace the current version with a version adapted from [this update script](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/roslyn/create-deps.sh), which would allow for custom NuGet repositories like [nuget2nix](https://github.com/winterqt/nuget2nix) does.

Thoughts?

Reviewed-by: winterqt <winterqt@users.noreply.github.com>
