From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.fancontrol: fix test; clean up module
Date: Mon, 17 May 2021 02:58:14 +0000
Message-ID: <122074.c841946035@nixpkgs.nixlore.dev>
In-Reply-To: <122074@nixpkgs.nixlore.dev>
References: <122074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122074#issuecomment-841946035
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i get similar failures once in a while
especially on kernel changes
i suspect there's something making the available end-points (`hwmon3/pwm1` in this case) not very stable
so far i've been able to get around it by either trying nixos-rebuild again, or going through `pwmconfig` again

i don't think it's due to the user & group stuff
but it is an issue i've encountered sporadically
