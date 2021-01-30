From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pebble: init at 4.6.0
Date: Sat, 30 Jan 2021 11:10:24 +0000
Message-ID: <111276.c770195705@nixpkgs.nixlore.dev>
In-Reply-To: <111276@nixpkgs.nixlore.dev>
References: <111276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111276#issuecomment-770195705
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can just create a single pull request with cvise and all dependencies.

Yes, but cvise has another dependency that is better split (for staging) and will not reach master for a while: #111275
Splitting this dependency too reduces the amount of changes to review when cvise will be ready for PR.

> The commit message should start with pythonPackages.pebble.

I though of that, but this package does not build since pebble 4.6.0 supports only python3. I'm going to change the title to python3Packages.pebble.
