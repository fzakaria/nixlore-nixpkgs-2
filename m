From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/duckdns: init
Date: Sun, 16 Oct 2022 23:35:47 +0000
Message-ID: <196297.r1143374774@nixpkgs.nixlore.dev>
In-Reply-To: <196297@nixpkgs.nixlore.dev>
References: <196297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196297#pullrequestreview-1143374774
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we need this module. Setting up a service that curls a target and a timer is quite simple and this does not integrate any software client. Also there are already other services which do something very similar and are more powerful like ddclient.
