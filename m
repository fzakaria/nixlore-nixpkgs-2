From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] firefox-{beta,devedition}-unwrapped: init at 112.0b6
Date: Thu, 23 Mar 2023 16:10:33 +0000
Message-ID: <222701.c1481475443@nixpkgs.nixlore.dev>
In-Reply-To: <222701@nixpkgs.nixlore.dev>
References: <222701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222701#issuecomment-1481475443
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we really need both beta and dev edition? The changes between the two are very minimal, and the build time effectively doubles.

The effective problem here is, that we expect to build the beta/devedition more often, than we have users consuming it.
