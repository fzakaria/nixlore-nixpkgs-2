From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloud19: init at 19.0.0
Date: Thu, 04 Jun 2020 00:11:52 +0000
Message-ID: <89427.c638525041@nixpkgs.nixlore.dev>
In-Reply-To: <89427@nixpkgs.nixlore.dev>
References: <89427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89427#issuecomment-638525041
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's interesting. I experienced a similar behavior, but (wrongly) assumed that I screwed up my initial upgrade attempt.

In my case, Nextcloud reported that `The files of the app [all apps in /var/lib/nextcloud/apps] were not replaced correctly` and I also managed to fix this by restarting phpfpm.

Before merging this, we should at least find the cause for issue.
