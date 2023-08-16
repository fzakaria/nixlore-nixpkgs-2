From: "RohanHart" <RohanHart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbeaver: 22.2.2 -> 23.0.4
Date: Wed, 16 Aug 2023 01:47:49 +0000
Message-ID: <232348.c1679848322@nixpkgs.nixlore.dev>
In-Reply-To: <232348@nixpkgs.nixlore.dev>
References: <232348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232348#issuecomment-1679848322
X-GitHub-Login: RohanHart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those additional patches weren't required to build locally either as long as the dependencies don't change between builds. The Tycho plugin hasn't been updated in DBeaver for a while and these open dependencies from https://mvnrepository.com/artifact/org.eclipse.platform/org.eclipse.equinox.p2.transport.ecf/1.3.300 will likely break any build because new versions come out all the time.
