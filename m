From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] astronomer: init at 1.1.3
Date: Fri, 18 Aug 2023 22:55:10 +0000
Message-ID: <250007.r1585292386@nixpkgs.nixlore.dev>
In-Reply-To: <250007@nixpkgs.nixlore.dev>
References: <250007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250007#pullrequestreview-1585292386
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM. Should the "custom endpoint" / automatic data collection be patched out? Doesn't seem to work and doubt it'll get fixed since the project is archived.

- https://github.com/ullaakut/astrolab#report-endpoint
- https://github.com/Ullaakut/astronomer/blob/master/pkg/signature/send.go
