From: "mlvzk" <mlvzk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.fancontrol: fix test; clean up module
Date: Mon, 17 May 2021 01:23:57 +0000
Message-ID: <122074.c841916901@nixpkgs.nixlore.dev>
In-Reply-To: <122074@nixpkgs.nixlore.dev>
References: <122074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122074#issuecomment-841916901
X-GitHub-Login: mlvzk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This new `User` and `Group` setting broke my configuration. The fancontrol service was failing with `Error: file hwmon3/pwm1 doesn't exist`
