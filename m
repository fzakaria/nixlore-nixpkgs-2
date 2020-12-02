From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.09] Network does not work (only ipv4)
Date: Wed, 02 Dec 2020 10:41:22 +0000
Message-ID: <105678.c737147245@nixpkgs.nixlore.dev>
In-Reply-To: <105678@nixpkgs.nixlore.dev>
References: <105678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105678#issuecomment-737147245
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems it was my fault.
prefixLength for the ipv4 network configuration was set to 24, but 22 is correct. In nixos 20.03 this did not cause any issues, but it does now with 20.09.

This seems to fix my issue here.
