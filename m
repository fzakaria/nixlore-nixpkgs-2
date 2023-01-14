From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [DRAFT] forgejo: init at 1.18.0-rc1-1
Date: Sat, 14 Jan 2023 22:32:59 +0000
Message-ID: <206493.c1382951027@nixpkgs.nixlore.dev>
In-Reply-To: <206493@nixpkgs.nixlore.dev>
References: <206493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206493#issuecomment-1382951027
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree we should have a separate module for Forgejo as well, sorry I missed this had that functionality. For now you should be able to use `services.gitea.package = pkgs.forgeo`
