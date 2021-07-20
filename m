From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arj: init at 3.10.22
Date: Tue, 20 Jul 2021 19:55:23 +0000
Message-ID: <130647.c883653981@nixpkgs.nixlore.dev>
In-Reply-To: <130647@nixpkgs.nixlore.dev>
References: <130647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130647#issuecomment-883653981
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Processing darwin builds seems to take forever. I've noticed the build on `x86_64-linux` because it fails to download the tarball. This seems to be caused by that particular sourceforge mirror it picked. Another mirror seems to work just fine.
