From: "kfollesdal" <kfollesdal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.databricks-connect: 7.3.10 -> 8.1.0
Date: Wed, 24 Mar 2021 10:34:12 +0000
Message-ID: <117395.c805698796@nixpkgs.nixlore.dev>
In-Reply-To: <117395@nixpkgs.nixlore.dev>
References: <117395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117395#issuecomment-805698796
X-GitHub-Login: kfollesdal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer I did not have time to test before the PR got merged. But have now tested databricks-connect, works fine. 

But this is bump from 7.3 that is LTS for Databricks Runtime to new runtime version 8.1. databricks-connect 8.1 do not work on Databricks Runtime 7.3, when I tested. 7.3 is probably what most people use at the moment.

Maybe split in two packages? For example databricks-connect_7 and databricks-connect_8? Or should we just let it be as it is and people just pinn right version of nixpkgs? What are the practice for this with other packages in nixpkgs?
