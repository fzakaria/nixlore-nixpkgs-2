From: "rdw20170120" <rdw20170120@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Meld displays nothing in right pane when comparing directories
Date: Wed, 24 Feb 2021 16:18:50 +0000
Message-ID: <106844.c785192935@nixpkgs.nixlore.dev>
In-Reply-To: <106844@nixpkgs.nixlore.dev>
References: <106844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106844#issuecomment-785192935
X-GitHub-Login: rdw20170120
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar, thank you for the suggestion.  I tried `nix-env -i gdk-pixbuf`.  I got a message that there were multiple derivations. 
 When I ran `meld`, I saw no difference.  I may have to try some other derivations.  I did this while still having the `adwaita-icon-theme` still installed.

I must confess that I am a bit surprised.  It has been my understanding that Nix derivations are exhaustive, so dependencies cannot be missed like this.  However, it seems to me now that it depends heavily on how thorough was the writer of the derivation.  Apparently it is still possible to pick up undeclared dependencies that make installation appear to work.  Am I correct?  I assume a strict sandbox is then the answer, which not everyone will take the trouble to invoke properly.
