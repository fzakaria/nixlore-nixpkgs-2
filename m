From: "KaiHa" <KaiHa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: fix test
Date: Mon, 21 Sep 2020 17:23:51 +0000
Message-ID: <97922.c696256095@nixpkgs.nixlore.dev>
In-Reply-To: <97922@nixpkgs.nixlore.dev>
References: <97922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97922#issuecomment-696256095
X-GitHub-Login: KaiHa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also realized that the test does not always fail. Sometimes after a long time the test succeeds.  For further debugging I have added a `ping` right after the `wait_for_text` and it doesn't seem that the internet is available when the test succeeds.  So I really have no clue what is going on there.
