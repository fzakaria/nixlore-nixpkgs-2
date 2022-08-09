From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.django_4: 4.0.7 -> 4.1
Date: Tue, 09 Aug 2022 16:09:05 +0000
Message-ID: <185536.c1209585792@nixpkgs.nixlore.dev>
In-Reply-To: <185536@nixpkgs.nixlore.dev>
References: <185536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185536#issuecomment-1209585792
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt It seems to be an upstream issue in django itself, which caused all the tests to fail (an error during database migration, which was essential for basically all the tests). I applied the fix and could build paperless-ngx.
