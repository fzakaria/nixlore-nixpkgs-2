From: "enderger" <enderger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LBRY will not start because of permission error
Date: Tue, 20 Apr 2021 14:43:13 +0000
Message-ID: <119933.c823332248@nixpkgs.nixlore.dev>
In-Reply-To: <119933@nixpkgs.nixlore.dev>
References: <119933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119933#issuecomment-823332248
X-GitHub-Login: enderger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, moving that file seems to actually cause that behavior. Unfortunately, since I am just wrapping the AppImage I don't know exactly if I can fix that. It seems like a state file used by Lbry's cryptocurrency, which cannot reside in the immutable Nix store. If anyone else has any ideas on how to fix this, I'd be more than happy to hear them, as I'm still pretty new to Nixpkgs.

Also, sorry for the delayed response, I was still waking up and don't usually get onto my machines until I've been up for a hour or 2. I was working off of the fact that it worked in every instance when getting it into Nixpkgs.
