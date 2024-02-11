From: "codifryed" <codifryed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coolercontrol: init at 1.1.1
Date: Sun, 11 Feb 2024 20:34:39 +0000
Message-ID: <248972.c1937862239@nixpkgs.nixlore.dev>
In-Reply-To: <248972@nixpkgs.nixlore.dev>
References: <248972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248972#issuecomment-1937862239
X-GitHub-Login: codifryed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@OPNA2608 

I tried to reproduce your issue on several systems, even under high load and couldn't get it to pop up. I have adjusted the login timeout so that the chance of that glitch happening again in the future should be near zero.

I squashed the commits and now there appears to be an upstream issue: The `liquidctl` build fails.
https://github.com/NixOS/nixpkgs/pull/288085

I'll keep an eye on that and push soon after that fix is through.
