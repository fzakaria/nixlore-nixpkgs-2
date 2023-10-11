From: "Ashvith10" <Ashvith10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: o3de
Date: Wed, 11 Oct 2023 16:19:19 +0000
Message-ID: <255307.c1758052503@nixpkgs.nixlore.dev>
In-Reply-To: <255307@nixpkgs.nixlore.dev>
References: <255307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255307#issuecomment-1758052503
X-GitHub-Login: Ashvith10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@QushyQushy there's actually a bunch of issues with building o3de, and most of it has to do with how the bash scripts fail, because of the shebang in Python and Shell script respectively. I don't have a lot of experience with using patches in Nix expressions. This project tries to download it's own Python binaries, which isn't reproducible, I think. Also, my system isn't powerful enough to build this. It would be better if someone with proper Nix proficiency looks into this. However, I can give this a last try.

[Here's](https://www.docs.o3de.org/docs/welcome-guide/setup/setup-from-github/building-linux/) the build instructions for Linux, if you want to try them for yourself.
