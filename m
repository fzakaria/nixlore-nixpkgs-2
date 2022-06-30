From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchgit hash is not deterministic anymore
Date: Thu, 30 Jun 2022 07:37:57 +0000
Message-ID: <179623.c1170874839@nixpkgs.nixlore.dev>
In-Reply-To: <179623@nixpkgs.nixlore.dev>
References: <179623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179623#issuecomment-1170874839
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The second bug is that specifying `leaveDotGit=true` produces non deterministic results. Evidence for this is provided by the following experiment:

This is a [known and longstanding issue](https://github.com/NixOS/nixpkgs/issues/8567).
