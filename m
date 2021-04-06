From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keycloak: use db username in db init scripts
Date: Tue, 06 Apr 2021 07:45:43 +0000
Message-ID: <117072.c813905508@nixpkgs.nixlore.dev>
In-Reply-To: <117072@nixpkgs.nixlore.dev>
References: <117072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117072#issuecomment-813905508
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! The problem with this is that changing `databaseUsername` after deploying will cause issues. I had an implementation that solved this initially, but it felt a bit overly complex: https://github.com/NixOS/nixpkgs/pull/99906#discussion_r508738856. It also didn't support MySQL at that point. Can I ask why you want to change the database user name?
