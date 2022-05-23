From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nextcloud24: init at 24.0.0
Date: Mon, 23 May 2022 15:46:34 +0000
Message-ID: <171736.c1134842424@nixpkgs.nixlore.dev>
In-Reply-To: <171736@nixpkgs.nixlore.dev>
References: <171736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171736#issuecomment-1134842424
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oof Nextcloud again :( 

I assume that the issue occurred because you already deployed PHP 8.1 and thus the app was marked as broken. Because of that we should make PHP 8.0 the default for each Nextcloud until this issue is fixed.

@alarsyo do you want to file a PR for that? :)
