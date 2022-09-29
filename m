From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Launch GameScope/Steam session from Display Manager
Date: Thu, 29 Sep 2022 22:32:59 +0000
Message-ID: <187507.c1262885746@nixpkgs.nixlore.dev>
In-Reply-To: <187507@nixpkgs.nixlore.dev>
References: <187507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187507#issuecomment-1262885746
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It may be worth adding a `programs.gamescope.optimus = true` so people don't have to figure the environment variables puzzle?

This isn't a bad suggestion, but it also seems a little too specific, since optimus is not the only possible prime setup. There are also different ways to run gamescope depending on preference. For example, passing the `prefer-vk-device` to your intel chip while also setting the prime offload vars will allow gamescope to start on your laptop screen but running with the stronger dgpu. Other times you might want it to launch on an external screen.

Not sure if it is worth all the trouble or not to capture all the possible configurations.
