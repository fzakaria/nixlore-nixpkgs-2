From: "ilikeavocadoes" <ilikeavocadoes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bluetooth headset audio becomes choppy after entering Teams meeting
Date: Mon, 10 May 2021 13:18:26 +0000
Message-ID: <120807.c836689046@nixpkgs.nixlore.dev>
In-Reply-To: <120807@nixpkgs.nixlore.dev>
References: <120807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120807#issuecomment-836689046
X-GitHub-Login: ilikeavocadoes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this perhaps due to Pulseaudio not supporting HFP yet, and Teams is switching the headphones to HSP? If the headset is new enough, it might not support HFP. Here's a related issue from Pulseaudio's Gitlab: https://gitlab.freedesktop.org/pulseaudio/pulseaudio/-/issues/1064
