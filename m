From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openocd: 0.11.0 -> 0.12.0
Date: Fri, 17 Feb 2023 04:47:01 +0000
Message-ID: <216607.c1434096633@nixpkgs.nixlore.dev>
In-Reply-To: <216607@nixpkgs.nixlore.dev>
References: <216607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216607#issuecomment-1434096633
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built with 
```
configureFlags = [
   "--enable-sysfsgpio"
   "--enable-bcm2835gpio"
 ];
```
Successfully flashed an `atsamc21g18a` that doesn't drive it's SWD pins, but unfortunately still cannot flash one that is driving the SWD pins. LGTM.
