From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jool: add service for setting up SIIT/NAT64
Date: Sun, 02 Jul 2023 14:28:27 +0000
Message-ID: <240982.c1616681685@nixpkgs.nixlore.dev>
In-Reply-To: <240982@nixpkgs.nixlore.dev>
References: <240982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240982#issuecomment-1616681685
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you provide an example? I'm not sure what you mean.

Anything like https://github.com/NixOS/nixpkgs/pull/240576/files#diff-628cfa6a677e3217387f1d0e3c820caaf0ea6eb5a874f673dfd92b80b0d11315R33-R47 but basically if you want to have multiple domains for each tenant with their own parts of such technologies (SIIT-DC, etc.), you need to be able to run multiple instances because they won't necessarily share everything.

Furthermore and hypothetically, if you want to run this in VRFs or network namespaces to do L3 or L2 isolation, there must be different instances, like in the mentioned PR.
