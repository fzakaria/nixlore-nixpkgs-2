From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/biboumi: init
Date: Tue, 01 Sep 2020 07:27:02 +0000
Message-ID: <94917.c684512916@nixpkgs.nixlore.dev>
In-Reply-To: <94917@nixpkgs.nixlore.dev>
References: <94917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94917#issuecomment-684512916
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a build failure around the hostname default value now, looks like we should either explicitely point to `config.networking.domain`, either inheriting `config.networking` here.

I'll have a deeper look to this tonight.
