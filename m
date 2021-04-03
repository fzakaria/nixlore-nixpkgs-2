From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: don't compress by ZSTD on 32-bit
Date: Sat, 03 Apr 2021 12:21:50 +0000
Message-ID: <118386.c812858131@nixpkgs.nixlore.dev>
In-Reply-To: <118386@nixpkgs.nixlore.dev>
References: <118386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118386#issuecomment-812858131
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But couldn't the buildPlatform be x86_64 for an i686 target? Or wouldn't that result in 32 bit memory allocation issues?
