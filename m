From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] btrbk: Use sudo or doas based on configuration
Date: Sat, 11 Mar 2023 11:27:18 +0000
Message-ID: <191974.c1464890681@nixpkgs.nixlore.dev>
In-Reply-To: <191974@nixpkgs.nixlore.dev>
References: <191974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191974#issuecomment-1464890681
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tu-maurice Thank you for this PR! I'm using Btrbk on my home server and wrote this wiki article https://nixos.wiki/wiki/Btrbk
I found this pull request because currently the Btrbk service fails because `sudo` is missing in the system. I didn't knew that I have to enable it in addition. So the check you've added seems to be useful.
I'll test it locally and on my server and will be happy to review it :)
