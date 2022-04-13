From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove Qt 5.14
Date: Wed, 13 Apr 2022 18:55:16 +0000
Message-ID: <108129.c1098378974@nixpkgs.nixlore.dev>
In-Reply-To: <108129@nixpkgs.nixlore.dev>
References: <108129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108129#issuecomment-1098378974
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel looking at this a little further -- how would you feel about bumping darwin's default Qt from 5.12 to 5.14? The justification given earlier in this PR is that 5.12 still had LTS support, while 5.14 was unsupported. At this point, 5.12 is no longer supported either. Given two non-ideal situations, maybe it's still at least better to get darwin by default up to 5.14 so it's running on a circa-2019 EOL library rather than a circa-2018 EOL library.
