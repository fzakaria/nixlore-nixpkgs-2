From: "kevingriffin" <kevingriffin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babelfish: add meta.platforms
Date: Wed, 13 Jan 2021 12:02:55 +0000
Message-ID: <109178.r567154977@nixpkgs.nixlore.dev>
In-Reply-To: <109178@nixpkgs.nixlore.dev>
References: <109178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109178#pullrequestreview-567154977
X-GitHub-Login: kevingriffin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I do like having `meta.platforms` be set explicitly. It honestly slipped my mind, because I based this off of another go package that didn't have it. As @Infinisil said, intersection merge feels like the most correct way of doing things in the future. 

I feel good either way given how few packages already have this, but have a weak preference for adding the explicit declaration in preparation for a more interesting merge strategy in the future.

Reviewed-by: kevingriffin <kevingriffin@users.noreply.github.com>
