From: "stuebinm" <stuebinm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mattermost: add secretFile option for declarative configs (again)
Date: Tue, 08 Mar 2022 11:36:58 +0000
Message-ID: <162479.c1061686696@nixpkgs.nixlore.dev>
In-Reply-To: <162479@nixpkgs.nixlore.dev>
References: <162479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162479#issuecomment-1061686696
X-GitHub-Login: stuebinm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've changed this to work as @pinpox suggested, and added a (very simple) nixos test to show that it works & mattermost behaves correctly in ignoring the value set via nix if it's also given in the environment file.
