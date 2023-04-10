From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildFHSEnvBubblewrap: support pname + version
Date: Mon, 10 Apr 2023 23:25:00 +0000
Message-ID: <225471.r1378245713@nixpkgs.nixlore.dev>
In-Reply-To: <225471@nixpkgs.nixlore.dev>
References: <225471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225471#pullrequestreview-1378245713
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Good idea here!  This is pretty nice.

The only suggestion I have here is to add this to `buildFHSUserEnvChroot` as well so that the are still drop-in replacements for each other (so that users can easily switch between them).

Although I see the comment in the code that we want to eventually drop `buildFHSUserEnvChroot`, so maybe that's why you didn't make the change.

Reviewed-by: cdepillabout <cdepillabout@users.noreply.github.com>
