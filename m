From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission: sent a warning and alias it to transmission_3
Date: Sat, 07 Oct 2023 08:48:34 +0000
Message-ID: <258058.c1751654543@nixpkgs.nixlore.dev>
In-Reply-To: <258058@nixpkgs.nixlore.dev>
References: <258058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258058#issuecomment-1751654543
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Usually, we would first do alias without warning (evaluation checks did not like warnings during package set evaluation, not sure if we now run the checks with `allowAliases = false`), then switch to a throw a cycle later. The workflow is not ideal but :woman_shrugging: 

But I am questioning whether such action is desirable when eventually we are going to drop `transmission_3` eventually (hopefully sooner than later) and then we will want `transmission` to point to Transmission 4.
