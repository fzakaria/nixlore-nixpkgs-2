From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ffmpeg: 4.2.3 -> 4.3
Date: Thu, 18 Jun 2020 04:56:55 +0000
Message-ID: <90541.c645772344@nixpkgs.nixlore.dev>
In-Reply-To: <90541@nixpkgs.nixlore.dev>
References: <90541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90541#issuecomment-645772344
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked at adding `rav1e` to `ffmpeg` but it [seems to need a cargo tool](https://github.com/xiph/rav1e#building-the-c-api) that isn't packaged in nixpkgs yet.
