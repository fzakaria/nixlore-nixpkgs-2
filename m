From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: force the user to set system.stateVersion
Date: Sun, 12 Dec 2021 02:10:37 +0000
Message-ID: <149877.c991821616@nixpkgs.nixlore.dev>
In-Reply-To: <149877@nixpkgs.nixlore.dev>
References: <149877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149877#issuecomment-991821616
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, any ideas on how I can avoid setting a default value?

if we're understanding this correctly: don't give a default, and add an assertion for `options.system.stateVersion.isDefined` with your chosen message
