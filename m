From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: localtime: Failed to start GeoClue2 Client
Date: Mon, 11 Oct 2021 17:00:50 +0000
Message-ID: <130555.c940198493@nixpkgs.nixlore.dev>
In-Reply-To: <130555@nixpkgs.nixlore.dev>
References: <130555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130555#issuecomment-940198493
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried now both:
1. Setting `appConfig.localtimed` that didn't really change anything.
2. `users = [ "localtimed" ]` didn't work because `geoclue` (or `systemd`?) complains that it needs a number and not a string. But the `localtimed` user is allocated randomly now.

I don't really have an idea how to go on. I am not an expert either.
