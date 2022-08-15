From: "haizaar" <haizaar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Desktop shortcuts intermittently stop working since KDE 5.25
Date: Mon, 15 Aug 2022 02:35:03 +0000
Message-ID: <185619.c1214550137@nixpkgs.nixlore.dev>
In-Reply-To: <185619@nixpkgs.nixlore.dev>
References: <185619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185619#issuecomment-1214550137
X-GitHub-Login: haizaar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I've localized the problem to windows of "Chromium Web Apps". I.e. window switching between regular chrome (and other windows) works fine. But if I Alt+Tab into Chromium Web App window, then I can't Alt+Tab out of it.

As well, all as all other global shortcuts are blocked while any Chromium Web App window is in focus.

Whatever Chrom(ium) is doing, I don't think it should be able to block global shortcuts...
