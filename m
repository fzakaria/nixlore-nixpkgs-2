From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloud: 20.0.12 -> 20.0.13, 21.0.4 -> 21.0.5, 22.1.1 -> 22.2.0
Date: Fri, 01 Oct 2021 12:57:48 +0000
Message-ID: <140089.c932203518@nixpkgs.nixlore.dev>
In-Reply-To: <140089@nixpkgs.nixlore.dev>
References: <140089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140089#issuecomment-932203518
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that nextcloud isn't compatible with mariadb 10.6. There's a workaround though. I'll apply it (with an eval-warning for users) and push it to that branch. After that, the change should be good to go.
