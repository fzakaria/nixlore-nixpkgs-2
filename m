From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hplip: fix hp-setup crash by adding proper NixOS PPD search path
Date: Sat, 09 Jan 2021 11:02:45 +0000
Message-ID: <108830.r564775753@nixpkgs.nixlore.dev>
In-Reply-To: <108830@nixpkgs.nixlore.dev>
References: <108830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108830#pullrequestreview-564775753
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems ok but in general I think our way of removing such FHS paths is bad and might not be reliable in future releases...
