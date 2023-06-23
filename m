From: "Dehumanizer77" <Dehumanizer77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unifi does not start in NixOS 23.05
Date: Fri, 23 Jun 2023 18:05:13 +0000
Message-ID: <236293.c1604650301@nixpkgs.nixlore.dev>
In-Reply-To: <236293@nixpkgs.nixlore.dev>
References: <236293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236293#issuecomment-1604650301
X-GitHub-Login: Dehumanizer77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirm that upgrading unifi gradually to mongodb 3.6, 4.0 and 4.2 before upgrading nixos to 23.05 fixes the issue. After upgrading to mongo 4.0 I also had to change featureCompatibilityVersion to 4.0 as per https://www.mongodb.com/docs/manual/release-notes/4.2-upgrade-standalone/ , otherwise the mongodb refused to start after upgrade to 4.2
