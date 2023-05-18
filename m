From: "RohanHart" <RohanHart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbeaver: 22.2.2 -> 23.0.4
Date: Thu, 18 May 2023 03:03:52 +0000
Message-ID: <232348.c1552340127@nixpkgs.nixlore.dev>
In-Reply-To: <232348@nixpkgs.nixlore.dev>
References: <232348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232348#issuecomment-1552340127
X-GitHub-Login: RohanHart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Tycho plugin depends on `org.eclipse.equinox.p2.transport.ecf` which has version-ranged dependencies. Not sure how to pin such a deep transitive dependency
