From: "iliaaz" <iliaaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dropbox: 83.4.152->111.3.447
Date: Mon, 23 Nov 2020 18:14:37 +0000
Message-ID: <104653.c732336691@nixpkgs.nixlore.dev>
In-Reply-To: <104653@nixpkgs.nixlore.dev>
References: <104653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104653#issuecomment-732336691
X-GitHub-Login: iliaaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 I'm happy to generate one but I didn't see a hash from Dropbox itself and there wasn't one previously included.

@prusnak After installation, the client updates itself to the most recent version so I used the version number that my client had settled upon at the time of committing. It's possible that it's already out of date but I can't think of any reason it would have loaded a beta release. That being said, I just followed the prior approach of bumping the version in order to solve the issue but I'm not clear what the virtue is of specifying the version number rather than relying on the redirect as you did. That would seem like a better long term solution to me.
