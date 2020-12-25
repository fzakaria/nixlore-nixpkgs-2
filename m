From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkgs/uwsgi: fix compiling and linking the php plugin in uwsgi
Date: Fri, 25 Dec 2020 23:09:58 +0000
Message-ID: <107403.c751298438@nixpkgs.nixlore.dev>
In-Reply-To: <107403@nixpkgs.nixlore.dev>
References: <107403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107403#issuecomment-751298438
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The backport process to stable branches (20.09 now) is manual and the policy is to only backport security or bug fixes.
This PR is technically fixing PHP supports, but it's really adding a new feature and does non-trivial changes to uwsgi: I don't think it's a good idea to backport it.

If you need it, you could pick the uwsgi package from the unstable channel while staying on 20.09. I can't find a guide or example right know, if you're interested I can explain it to you.
