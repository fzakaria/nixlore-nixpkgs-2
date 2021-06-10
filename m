From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pleroma: init at 2.3.50
Date: Thu, 10 Jun 2021 08:13:29 +0000
Message-ID: <125934.c858412651@nixpkgs.nixlore.dev>
In-Reply-To: <125934@nixpkgs.nixlore.dev>
References: <125934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125934#issuecomment-858412651
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please note that this is not a stable release. The latest stable release, 2.3.0, does not build with Erlang/OTP 24 for various reasons. We can either merge this non-release version or wait for the next release to happen. I'm running this on my instance either way.
I haven't found a good way to set the Erlang/OTP version, but it will likely be required to change pleroma to a fixed Erlang/OTP version when we update the default one.
