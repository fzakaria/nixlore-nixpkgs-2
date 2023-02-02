From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cinnamon.cinnamon-common: various changes
Date: Thu, 02 Feb 2023 12:26:10 +0000
Message-ID: <213561.c1413659727@nixpkgs.nixlore.dev>
In-Reply-To: <213561@nixpkgs.nixlore.dev>
References: <213561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213561#issuecomment-1413659727
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay I am going to do this, if you run into issues with libsoup things, specifically https://github.com/NixOS/nixpkgs/pull/213561/commits/bdc6404b0f8bea200b3633431814d700c612b04b, try to remove third-party spices/applets/... (since we are holding back libsoup2 specifically for third-party stuff)
