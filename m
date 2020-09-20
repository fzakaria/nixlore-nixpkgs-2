From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/promscale: init
Date: Sun, 20 Sep 2020 21:10:27 +0000
Message-ID: <97372.c695836824@nixpkgs.nixlore.dev>
In-Reply-To: <97372@nixpkgs.nixlore.dev>
References: <97372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97372#issuecomment-695836824
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, MR is updated addressing your suggestions.

I should also extend `services.prometheus` with [remote_write](https://prometheus.io/docs/prometheus/latest/configuration/configuration/#remote_write) and [remote_read](https://prometheus.io/docs/prometheus/latest/configuration/configuration/#remote_read). Probably in another MR #99180, when ready to merge this one.
