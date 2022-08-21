From: "yrd" <yrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] outline: init at 0.65.2
Date: Sun, 21 Aug 2022 06:03:21 +0000
Message-ID: <161805.c1221475291@nixpkgs.nixlore.dev>
In-Reply-To: <161805@nixpkgs.nixlore.dev>
References: <161805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161805#issuecomment-1221475291
X-GitHub-Login: yrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!

@aanderse I thought about using freeform options but given that that's basically the same as using `systemd.services.outline.environment` anyway I didn't bother. Hope that's in spirit of the RFC ^^

And where did you find a cronjob? Even their [Dockerfile](https://github.com/outline/outline/blob/main/Dockerfile) doesn't seem to call anything…
