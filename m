From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hostapd: rewrite to support multi-AP, WiFi 6, password from file, and more
Date: Mon, 08 May 2023 19:25:59 +0000
Message-ID: <222536.c1538923618@nixpkgs.nixlore.dev>
In-Reply-To: <222536@nixpkgs.nixlore.dev>
References: <222536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222536#issuecomment-1538923618
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I'd consider this done for now, all the main features are ready and working on the cards I have access to. More testing would be greatly appreciated, as always. Changes in the most recent push:

- Added assertions to ensure valid BSS names
- Expose bssid and require setting it when using multiple BSS
- Rebased on master

A followup PR might later address stuff like

- bssid deduction for multiple bss
- Exposing more WiFi 6/6E related options
