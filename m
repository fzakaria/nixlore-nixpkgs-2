From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Make socket activated user dbus session mandatory
Date: Tue, 15 Sep 2020 21:38:04 +0000
Message-ID: <97801.c692993568@nixpkgs.nixlore.dev>
In-Reply-To: <97801@nixpkgs.nixlore.dev>
References: <97801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97801#issuecomment-692993568
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bb010g I would be very much against trying to get this into 20.09. Since it involves a stdenv change I haven't been able to comprehensive test due to the amount of rebuilds necessary (https://nixbuild.net/ has helped a lot but still it is a slow process) so I imagine there might be some cases that have not been covered. It will absolutely have to stabilize in staging-next and master for some time.
