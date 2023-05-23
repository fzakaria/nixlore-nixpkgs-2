From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-23.05] grocy, limesurvey: mark as broken due to lack of PHP 8.1 compatibility
Date: Tue, 23 May 2023 09:59:57 +0000
Message-ID: <233549.c1558955429@nixpkgs.nixlore.dev>
In-Reply-To: <233549@nixpkgs.nixlore.dev>
References: <233549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233549#issuecomment-1558955429
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure this should be backported. This is a breaking change and 23.05 will have to live with PHP 8.0 anyway so there is really no need to break those packages.
