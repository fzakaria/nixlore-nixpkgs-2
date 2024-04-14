From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Apps launched by xdg-open can misbehave when called from FHS envs or wrapped programs
Date: Sun, 14 Apr 2024 03:45:55 +0000
Message-ID: <160923.c2053887333@nixpkgs.nixlore.dev>
In-Reply-To: <160923@nixpkgs.nixlore.dev>
References: <160923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160923#issuecomment-2053887333
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on the discussion here and the fact Firefox (with an executable .desktop file which brave doesn't have) works perfectly, while Joplin-Desktop opening links -> Brave browser does this:
![image](https://github.com/NixOS/nixpkgs/assets/4991612/bf7e25c9-9f7a-4910-b9f8-2db001d54cdc)
![image](https://github.com/NixOS/nixpkgs/assets/4991612/3d2408e2-30b3-4c17-86ba-6446c9ec0332)

I'm having this same challenge...  I'll give @sbuller's overlay a try and hope for a less hacky fix to this issue to eventually emerge.  :beers:
