From: "codifryed" <codifryed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coolercontrol: init at 1.1.1
Date: Sat, 10 Feb 2024 15:52:58 +0000
Message-ID: <248972.c1937049147@nixpkgs.nixlore.dev>
In-Reply-To: <248972@nixpkgs.nixlore.dev>
References: <248972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248972#issuecomment-1937049147
X-GitHub-Login: codifryed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, thanks for the info @OPNA2608. 

I think the login-startup-timing for the desktop app then needs another tweak to avoid that. The desktop app in particular at startup is under a lot of load and can cause some noticeable delay until things have smoothed out. Understandably, it's unclear what to do in that situation. I'll add a bug report for others to know they can just click on 'login' afterwards if they experience this glitch, along with some more wiki info.
