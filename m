From: "Ovyerus" <Ovyerus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rootless podman/slirp4netns sandbox blocks dns
Date: Thu, 19 Oct 2023 07:00:52 +0000
Message-ID: <231191.c1770182946@nixpkgs.nixlore.dev>
In-Reply-To: <231191@nixpkgs.nixlore.dev>
References: <231191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231191#issuecomment-1770182946
X-GitHub-Login: Ovyerus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran into this today with Docker Rootless as well! The `resolv.conf` fix above worked.
