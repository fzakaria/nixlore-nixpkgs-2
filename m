From: "datMaffin" <datMaffin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add avif support to KDE
Date: Sun, 27 Jun 2021 18:28:28 +0000
Message-ID: <125920.c869206363@nixpkgs.nixlore.dev>
In-Reply-To: <125920@nixpkgs.nixlore.dev>
References: <125920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125920#issuecomment-869206363
X-GitHub-Login: datMaffin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

KImageFormat does currently not seem build:

See comments in PR of libavif upgrade: https://github.com/NixOS/nixpkgs/pull/128064

The following fix, which looks to be included in `v5.83.0-rc1`  seems relevant: 
https://invent.kde.org/frameworks/kimageformats/-/commit/bf3f94da766d66a0470ab744dbe1ced4697b572d
