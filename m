From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chatty: unbreak by migrating to libsoup3
Date: Thu, 13 Oct 2022 23:09:52 +0000
Message-ID: <195872.c1278269890@nixpkgs.nixlore.dev>
In-Reply-To: <195872@nixpkgs.nixlore.dev>
References: <195872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195872#issuecomment-1278269890
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a way we can safely patch chatty to unbreak it? libsoup3 dependence comes via evolution-data-server, but I see https://source.puri.sm/Librem5/chatty/-/blob/8b888af985343bf3b21bcd7f2ee5d598dc62f95f/debian/control doesn't depend on evolution. Rather, that depends on https://packages.debian.org/sid/libebook-contacts1.2-dev . Perhaps we can split that out?
