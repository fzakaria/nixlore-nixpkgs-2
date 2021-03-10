From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Murmur doesn't build without re2, doesn't depend on it
Date: Wed, 10 Mar 2021 11:57:38 +0000
Message-ID: <115745.c795312575@nixpkgs.nixlore.dev>
In-Reply-To: <115745@nixpkgs.nixlore.dev>
References: <115745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115745#issuecomment-795312575
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The extra dependency should probably be conditional on `grpcSupport`.
