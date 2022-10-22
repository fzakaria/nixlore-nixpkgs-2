From: "Zonsopkomst" <Zonsopkomst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnucash needs dconf
Date: Sat, 22 Oct 2022 01:26:51 +0000
Message-ID: <168205.c1287572400@nixpkgs.nixlore.dev>
In-Reply-To: <168205@nixpkgs.nixlore.dev>
References: <168205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168205#issuecomment-1287572400
X-GitHub-Login: Zonsopkomst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar @AndersonTorres @rski (adding maintainers)- Could a simple solution be to document that dconf should be installed along side Gnucash, such as in the "How to Install" section on nixos.org (and/or the upcoming Tweag manual or nix.dev or whatever other site will be the official manual at some point :) )?  More work and complexity would be negative, but something simple that contains a flag as to why the application is not saving the state could be useful.  I had opened a discourse post (https://discourse.nixos.org/t/gnucash-not-saving-last-state/22307/2) as I ran into the same issue recently, but there is no documentation available on the subject for laypeople.  Just a thought.  This is where I go whenever I start looking for a package:

![image](https://user-images.githubusercontent.com/73287303/197309769-9c4c014d-48bb-4777-b7ce-8185615f6b08.png)

And of course- thank you and great work guys!
