From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/containers: allow containers with long names to create private networks
Date: Wed, 14 Oct 2020 21:11:09 +0000
Message-ID: <100433.c708662323@nixpkgs.nixlore.dev>
In-Reply-To: <100433@nixpkgs.nixlore.dev>
References: <100433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100433#issuecomment-708662323
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As this only checks for the booted kernel (which can differ from the one currently running) how does this behave when switching to a new system with 5.8+ configured, but having booted an older kernel? Is there an error message printed by nspawn?

Or are the links just named differently?
