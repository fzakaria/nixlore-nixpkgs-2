From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: restore OpenCL support.
Date: Wed, 08 Sep 2021 08:53:51 +0000
Message-ID: <136402.r748854857@nixpkgs.nixlore.dev>
In-Reply-To: <136402@nixpkgs.nixlore.dev>
References: <136402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136402#pullrequestreview-748854857
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I haven't tested the driver but the changes look reasonable to me.
The closure size for the other outputs didn't change:
- before:
  - out:         33.2M
  - dev:         38.4M
  - drivers:    864.5M

- after:
  - out:         33.2M
  - dev:         38.4M
  - drivers:    864.5M
  - opencl:       1.0G

so I think it's safe to be merged. Even if the drivers have some issue it's still an improvement over the current situation.

Reviewed-by: rnhmjoj <rnhmjoj@users.noreply.github.com>
