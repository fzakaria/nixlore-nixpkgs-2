From: "KamWithK" <KamWithK@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/swww: init at 0.7.3
Date: Thu, 19 Dec 2024 11:04:30 +0000
Message-ID: <227917.c2553430658@nixpkgs.nixlore.dev>
In-Reply-To: <227917@nixpkgs.nixlore.dev>
References: <227917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227917#issuecomment-2553430658
X-GitHub-Login: KamWithK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was looking at this but noticed `swww-init` is used despite it being deprecated, you get the following warning when running it:
```
DEPRECATION WARNING: `swww init` IS DEPRECATED. Call `swww-daemon` directly instead
Error: "There seems to already be another instance running..."
```
