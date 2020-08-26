From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/95] Fix cycle detected in Darwin->Linux cross GCC
Date: Wed, 26 Aug 2020 22:33:13 +0000
Message-ID: <96404.c681157822@nixpkgs.nixlore.dev>
In-Reply-To: <96404@nixpkgs.nixlore.dev>
References: <96404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96404#issuecomment-681157822
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it does both

staging -> staging-next -> master: to bring changes from staging to master, but allowing for stabilization

master -> staging-next -> staging: to prevent staging and staging-next from diverging from master significantly (this is usually done after staging-next PR is completed, because it should have changes in master already in it)

master -> staging-next: done frequently in `staging-next` PR/stabilization period So that changes in master can be applied and rebuilt off of changes from staging.
