From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed to set up credentials: Protocol error with systemd 254
Date: Tue, 24 Oct 2023 15:03:30 +0000
Message-ID: <258371.c1777433572@nixpkgs.nixlore.dev>
In-Reply-To: <258371@nixpkgs.nixlore.dev>
References: <258371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258371#issuecomment-1777433572
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same problem without specifying `Type="oneshot"` to one of my services. I believe the default type is "simple". This doesn't seem related to the service type.
