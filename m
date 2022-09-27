From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.psygnal: 0.3.5 -> 0.4.2
Date: Tue, 27 Sep 2022 18:07:39 +0000
Message-ID: <192560.c1259872139@nixpkgs.nixlore.dev>
In-Reply-To: <192560@nixpkgs.nixlore.dev>
References: <192560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192560#issuecomment-1259872139
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

numpy removed some of their "deprecated" APIs.

Not sure why they didn't do a major version bump... 

EDIT: looks like major version bumps are for ABI changes, but minor versions can remove "deprecated" APIs
