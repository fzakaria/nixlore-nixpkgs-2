From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbt-core: init at 1.4.4
Date: Sun, 02 Jul 2023 05:09:53 +0000
Message-ID: <220305.r1509459382@nixpkgs.nixlore.dev>
In-Reply-To: <220305@nixpkgs.nixlore.dev>
References: <220305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220305#pullrequestreview-1509459382
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is really useful, so let's land this (and maybe update to the latest 1.5.2 release if you have time). It's not an easy package, and it looks like upstream makes a lot of changes to how the package is built in each minor version, so great job so far!

Have you thought about how to handle plugins? Normally, we are supposed to install `dbt-postgres`, `dbt-bigquery`, etc. into a virtualenv in order to use them.
