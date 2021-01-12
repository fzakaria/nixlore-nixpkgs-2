From: "InLaw" <InLaw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python3x vs Python3xFull # interpreter does not know about replaced/stripped pacakges of minimal python called pkgs.python38
Date: Tue, 12 Jan 2021 17:56:34 +0000
Message-ID: <108840.c758833023@nixpkgs.nixlore.dev>
In-Reply-To: <108840@nixpkgs.nixlore.dev>
References: <108840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108840#issuecomment-758833023
X-GitHub-Login: InLaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IT is NOT about changing the world. It's about change the name of a slim version of Python according to the standard semantic which very developer would expect (e.g. see docker)

----

one of THE MAIN reasons why it is necessary, is that all pypi packages expect the original python interpreter to be installed with - NOT a slim version.
-> only with the python interpreter that represents the original one technically, there will be a way to enable smoothly and with "ease" pypi package imports without running into unnecessary issues and errors

----

Sorry but

please see the topic on [discourse](https://discourse.nixos.org/t/understand-nixpkgs-structure-semantic/10813)
- it shows clearly that no one (not experts) could explain it (or know about the origin/reason)
- there is [no other reason](https://discourse.nixos.org/t/python3x-vs-python3xfull-package-name-change-in-2016-vs-standardized-semantic-adopt-to-standard-python-semantic/10896/3) mentioned then the difference in size of python38 and python38Full

-> everyone who cares about <3.4M (e.g. for micro-services) can use the current slim python version // so no reason to not rename it to what current python38 is
-> do the double check and see that due to the python package dependencies there will be "never" really a difference ==3.4M of overhead. The package dependencies which will come with other installed packages will vanish die difference to zero
- create a web development environment
- create a data science environment
- ...
and test the size like I did!

"no one" with think about the right semantic as regression (for sure there could be FRidh, ..)

----

I don't know "any one" who would think of calling a slim python version "python38-slim" instead of python38 (which creates confusion to be mixed up with the original Python38 interpreter) wouldn't be a progress into the right direction.

To open nix python development to a broader user group of developers [which currently not working with it because it fails .. for their environments] - it would be helpful

Not only me wasted hours because environments failed "without" a clear reason
- most people do not investigate the reason but using e.g. ubuntu/conda instead
