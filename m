From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] parsedmarc: Add package and NixOS module
Date: Fri, 23 Jul 2021 10:10:15 +0000
Message-ID: <125404.c885537216@nixpkgs.nixlore.dev>
In-Reply-To: <125404@nixpkgs.nixlore.dev>
References: <125404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125404#issuecomment-885537216
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fadenb Well, you shouldn't have to set it, since it's defaulted to `true` when the `parsedmarc` service is enabled (`services.parsedmarc.provision.geoIP` defaults to `true`), so that's strange.. I've rebased on `master` including the fixes from #126058, which probably solves the issue you're encountering.
