From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sundials: 5.3.0 -> 5.6.1
Date: Mon, 04 Jan 2021 13:36:05 +0000
Message-ID: <107286.c753978496@nixpkgs.nixlore.dev>
In-Reply-To: <107286@nixpkgs.nixlore.dev>
References: <107286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107286#issuecomment-753978496
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I found out why upstream has introduced this regression:

This line:

https://github.com/LLNL/sundials/blob/5cf0b639797d12acd26ccd8459839ac5784abe04/cmake/SundialsSetupCompilers.cmake#L50

is different than this:

https://github.com/LLNL/sundials/pull/19/files#diff-1e7de1ae2d059d21e1dd75d5812d5a34b0222cef273b7c3a2af62eb747f9d20aR48

Should I open a PR upstream?
