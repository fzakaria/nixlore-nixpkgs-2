From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] miniflux: 2.0.46 -> 2.0.47
Date: Thu, 24 Aug 2023 09:05:58 +0000
Message-ID: <250948.c1691300600@nixpkgs.nixlore.dev>
In-Reply-To: <250948@nixpkgs.nixlore.dev>
References: <250948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250948#issuecomment-1691300600
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```diff
> -    "-s" "-w" "-X miniflux.app/version.Version=${version}"
> +    "-s" "-w" "-X miniflux.app/v2/internal/version.Version=${version}"
> ```

fixed
