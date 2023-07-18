From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nickel: disable checks on Darwin
Date: Tue, 18 Jul 2023 10:08:01 +0000
Message-ID: <243989.c1639927986@nixpkgs.nixlore.dev>
In-Reply-To: <243989@nixpkgs.nixlore.dev>
References: <243989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243989#issuecomment-1639927986
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@felschr I've switched to `stdenv.isDarwin` and added same clause to `nls`.
