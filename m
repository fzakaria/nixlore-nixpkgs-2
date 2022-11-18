From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nextcloud-notify-push: init at 0.5.0
Date: Fri, 18 Nov 2022 18:07:25 +0000
Message-ID: <201780.c1320361272@nixpkgs.nixlore.dev>
In-Reply-To: <201780@nixpkgs.nixlore.dev>
References: <201780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201780#issuecomment-1320361272
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If people really want it, we can put it into the `services.nextcloud` namespace, but I don't think we should put it in the actual `nextcloud.nix` it's already way too blown up.

yeah i was focusing for the namespace here, so the actual thing is then basically hidden and a user could define, that client push to desktop app should be enabled and be done afterwards (of course would be still nice to be able to configure some things). but at the end thats just my personal opinion. Having it in a seperat namespace is for me also fine.
