From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-in-stage1: include firmware in initrd
Date: Mon, 02 May 2022 13:56:09 +0000
Message-ID: <171246.c1114912323@nixpkgs.nixlore.dev>
In-Reply-To: <171246@nixpkgs.nixlore.dev>
References: <171246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171246#issuecomment-1114912323
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`mkModulesClosure` only grabs the firmware for the modules that are included in the initrd, so the answer is "it depends", and also "as little as possible".
