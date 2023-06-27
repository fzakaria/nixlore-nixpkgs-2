From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] semgrep{,-core}: 1.15.0 -> 1.27.0
Date: Tue, 27 Jun 2023 07:03:54 +0000
Message-ID: <235466.c1608914588@nixpkgs.nixlore.dev>
In-Reply-To: <235466@nixpkgs.nixlore.dev>
References: <235466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235466#issuecomment-1608914588
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for linking @DamienCassou 

So yes, this falls under

> Version updates which include new functionality (but no breaking changes) 

Most people wont add the backport label because its extra effort, but in this case semgrep was stuck on 1.15.0 for ages and there was a version update request issue.
If it isnt backported 23.05 will have the same old version of semgrep as 22.11 all the way until 23.11
