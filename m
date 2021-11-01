From: "skogsbrus" <skogsbrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ActivityWatch
Date: Mon, 01 Nov 2021 23:29:43 +0000
Message-ID: <97379.c956882746@nixpkgs.nixlore.dev>
In-Reply-To: <97379@nixpkgs.nixlore.dev>
References: <97379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97379#issuecomment-956882746
X-GitHub-Login: skogsbrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Made some progress tonight on this with the python server. I can install all modules and run aw-qt.  The flask server responds to requests from the chrome extension, but I get 404s :thinking: Probably some paths that aren't included in the install somehow

Current state: https://github.com/skogsbrus/os/pull/6/files

As for the web ui, I don't think we need to include it? AFAIK it's just the code for the web extensions. The official releases don't even include it.

Copied most of the modules from yours @jtojnar, so really thanks for your work! :pray: 

Edit: So I think the 404s are due to me not packaging aw-webui... Guess we'll need it after all. Seems to be included in the official releases under the `aw-server*` components
