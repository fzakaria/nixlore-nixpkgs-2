From: "sochotnicky" <sochotnicky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pentablet: Unify packages?
Date: Wed, 27 Dec 2023 15:53:54 +0000
Message-ID: <213263.c1870427990@nixpkgs.nixlore.dev>
In-Reply-To: <213263@nixpkgs.nixlore.dev>
References: <213263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213263#issuecomment-1870427990
X-GitHub-Login: sochotnicky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've started cleaning up the package, noticed some additional oddities (i.e. we call `sed` on the binary to replace a string where it looks for configs which is very brittle). I'm trying to replace it with buildFHSEnv but hitting some issues (I am probably "holding it wrong"). 

All that just to say - I might not get to finalize this rework anytime soon.
