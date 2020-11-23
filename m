From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [20.09] gitlab: 13.0.14 -> 13.6.0
Date: Mon, 23 Nov 2020 17:01:55 +0000
Message-ID: <104587.c732293092@nixpkgs.nixlore.dev>
In-Reply-To: <104587@nixpkgs.nixlore.dev>
References: <104587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104587#issuecomment-732293092
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't do much testing other than running the NixOS test, so it's definitely possible. Sorry about that.
I would port git 2.29.2 as a seperate attribute and change GitLab things to use that. Does that idea sound good to you?
