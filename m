From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin stdenv is broken on staging
Date: Thu, 13 Jan 2022 23:15:55 +0000
Message-ID: <154810.c1012605192@nixpkgs.nixlore.dev>
In-Reply-To: <154810@nixpkgs.nixlore.dev>
References: <154810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154810#issuecomment-1012605192
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did a `git bisect`. It reported 29526bc2eb9463515d0568c05e28b8a3bec09c91 as the first bad commit.
