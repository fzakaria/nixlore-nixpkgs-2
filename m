From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazarr: 1.1.1 -> 1.1.2
Date: Wed, 02 Nov 2022 11:33:10 +0000
Message-ID: <196801.c1300156354@nixpkgs.nixlore.dev>
In-Reply-To: <196801@nixpkgs.nixlore.dev>
References: <196801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196801#issuecomment-1300156354
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you add `time.timeZone = "UTC";` to the nixos test configuration the test also _pass_. Apparently bazarr tries to use UTC itself when no timezone is given, but it fails. Explicitly setting the timezone seems to work.

I made an upstream issue: https://github.com/morpheus65535/bazarr/issues/1983
