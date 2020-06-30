From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildrustPackage doesn't have pkgconfig in path anymore and fails to build crates with native dependencies
Date: Tue, 30 Jun 2020 22:28:14 +0000
Message-ID: <91775.c652079350@nixpkgs.nixlore.dev>
In-Reply-To: <91775@nixpkgs.nixlore.dev>
References: <91775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91775#issuecomment-652079350
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arianvp first of all, shouldn't `pkg-config` be in `nativeBuildInputs`?

Apart from that, if it's fine on 20.03, it *may* be related to #82342 since this is the only bigger change related to `buildRustPackage`. I can investigate tomorrow unless the `nativeBuildInputs`-thing is the culprit.
