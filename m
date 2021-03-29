From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Automatically update nodePackages
Date: Mon, 29 Mar 2021 11:12:42 +0000
Message-ID: <112831.c809294966@nixpkgs.nixlore.dev>
In-Reply-To: <112831@nixpkgs.nixlore.dev>
References: <112831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112831#issuecomment-809294966
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am too in favor of automated updates to all node packages but I never thought it would be acceptable in Nixpkgs, I also don't think this should go through the PR bottle neck as suggested here but I understand why it's a sensitive issue in Nixpkgs. Hence I created:

https://gitlab.com/doronbehar/nixNodeJSPkgs

Which is a flake that runs automatic updates via GitLab's CI and commits them directly. It's still not ready for an official announcement yet, because it fails to build the only package I'm interested in due to https://github.com/svanderburg/node2nix/issues/233 .

I also want the update to run every day, because the package I wish to build there gets a new release every 1-2 days: https://github.com/balena-io/balena-cli/releases .
