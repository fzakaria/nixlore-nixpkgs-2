From: "codifryed" <codifryed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coolercontrol: init at 1.1.1
Date: Tue, 09 Jan 2024 23:40:37 +0000
Message-ID: <248972.c1883965752@nixpkgs.nixlore.dev>
In-Reply-To: <248972@nixpkgs.nixlore.dev>
References: <248972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248972#issuecomment-1883965752
X-GitHub-Login: codifryed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got it building again and have tested the daemons. 🎉 The UI I have difficulty testing though. (new dependencies and no more qt)

@OPNA2608 when you have a moment could you take a look?  
Also I'm not sure if I've done it the best way, but took some inspiration from other packages. Please also check if the UI is reachable on your machine from the daemon directly at http://localhost:11987/ as well as the desktop app.

FYI: migration info here: https://gitlab.com/coolercontrol/coolercontrol/-/issues/228
