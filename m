From: "Eken-beep" <Eken-beep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wmenu: init at 0.1.2
Date: Sun, 26 Feb 2023 11:34:30 +0000
Message-ID: <218300.c1445337622@nixpkgs.nixlore.dev>
In-Reply-To: <218300@nixpkgs.nixlore.dev>
References: <218300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218300#issuecomment-1445337622
X-GitHub-Login: Eken-beep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok the building of the binary works for me too after disabling warnings but it crashes instantly with a similar error message as the warning; 
```
wmenu: ../main.c:1019: menu_init: Assertion `state->layer_shell != NULL' failed.
fish: Job 1, './result/bin/wmenu' terminated by signal SIGABRT (Abort)
```
I'll report this issue to wmenu as for now, should i mark the package as broken and proceed or something?
