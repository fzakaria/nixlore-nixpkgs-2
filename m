From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomad_1_3: init at 1.3.0
Date: Wed, 11 May 2022 19:25:19 +0000
Message-ID: <172594.r969885202@nixpkgs.nixlore.dev>
In-Reply-To: <172594@nixpkgs.nixlore.dev>
References: <172594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172594#pullrequestreview-969885202
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

We usually do not bump to the newest nomad release as soon as it is out, instead waiting until several point releases in to avoid any teething problems a new release might have. In the case of 1.3, I think it's super important we keep following that plan, considering:

> agent: The state database on both clients and servers will automatically migrate its underlying database on startup. Downgrading to a previous version of an agent after upgrading it to Nomad 1.3 is not supported.

This is the first time in a while Nomad doesn't have a downgrade path. Let's not force anyone onto the very first stable release immediately.
