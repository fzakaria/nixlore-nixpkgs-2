From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.networkd.privacy test broken by systemd 247 upgrade
Date: Wed, 23 Dec 2020 12:45:41 +0000
Message-ID: <106858.c750281719@nixpkgs.nixlore.dev>
In-Reply-To: <106858@nixpkgs.nixlore.dev>
References: <106858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106858#issuecomment-750281719
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I sent a fix for `IPv6PrivacyExtensions=kernel` [upstream](https://github.com/systemd/systemd/pull/18069). However, I think NixOS should keep setting `IPv6PrivacyExtensions=true/false/prefer-public` as it does currently - it's closer to the rest of the network config, and more visible than a sysctl setting set deep in the module system.
