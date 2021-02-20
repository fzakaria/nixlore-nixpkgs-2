From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_14: set knownVulnerabilities
Date: Sat, 20 Feb 2021 18:19:09 +0000
Message-ID: <113054.c782727136@nixpkgs.nixlore.dev>
In-Reply-To: <113054@nixpkgs.nixlore.dev>
References: <113054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113054#issuecomment-782727136
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should this really have been backported? This breaks evaluation of a whole bunch of stuff, e.g. if you have syncthing or caddy in you system.
