From: "joshuaclayton" <joshuaclayton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unused: init at 0.2.1
Date: Fri, 18 Dec 2020 02:59:40 +0000
Message-ID: <107077.c747836636@nixpkgs.nixlore.dev>
In-Reply-To: <107077@nixpkgs.nixlore.dev>
References: <107077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107077#issuecomment-747836636
X-GitHub-Login: joshuaclayton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~@lrworth on second thought, I'm still seeing issues with mimalloc compiling on ubuntu correctly in GH actions: https://github.com/unused-code/unused/runs/1574360688?check_suite_focus=true~~

~~Until I work that out, I think we'll be on pause for a 0.2 release (mimalloc cuts execution time by 30%+ here, so I don't want to out-right remove it without investigating further).~~

I spoke too soon – I was able to cut 0.2.0, available [here](https://github.com/unused-code/unused/releases/tag/0.2.0).
