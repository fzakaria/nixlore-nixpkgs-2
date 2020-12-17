From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ``services.redmine.settings.production.email_delivery.smtp_settings`` has no effect
Date: Thu, 17 Dec 2020 12:05:49 +0000
Message-ID: <106992.c747399775@nixpkgs.nixlore.dev>
In-Reply-To: <106992@nixpkgs.nixlore.dev>
References: <106992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106992#issuecomment-747399775
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't believe so, because I can get `:smtp` or `"smtp"` to both work (with minimal options tested). After poking through a little `redmine` code (**warning:** I don't know any `ruby`) I'm not convinced that is the issue... but I could most certainly be wrong on that.
