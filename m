From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snis: init at 20211017
Date: Sun, 23 Jan 2022 16:29:19 +0000
Message-ID: <142034.c1019519746@nixpkgs.nixlore.dev>
In-Reply-To: <142034@nixpkgs.nixlore.dev>
References: <142034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142034#issuecomment-1019519746
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the trick is to lie to it:
```
SDL_VIDEODRIVER=x11 snis_launcher
```
That worked for me, though I have no idea how to play and ran out of fuel. Thanks for packaging!
