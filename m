From: "mibmo" <mibmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swhkd: init at 1.2.2
Date: Tue, 19 Sep 2023 12:41:31 +0000
Message-ID: <255374.c1725436710@nixpkgs.nixlore.dev>
In-Reply-To: <255374@nixpkgs.nixlore.dev>
References: <255374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255374#issuecomment-1725436710
X-GitHub-Login: mibmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tested it out and its working great for me! Would you be planning to add polkit rules and services so that it can be started automatically on boot? 

I've not done any work with Polkit, but I am writing a module for it :) I can't decide whether it should be nixos or home-manager though; afaik swhks has to run as your specific user and that just seems more suitable for HM.

If you need it ASAP, I can push my work somewhere :)
