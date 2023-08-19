From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pdf-sign install failure
Date: Sat, 19 Aug 2023 12:34:29 +0000
Message-ID: <250046.c1684934437@nixpkgs.nixlore.dev>
In-Reply-To: <250046@nixpkgs.nixlore.dev>
References: <250046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250046#issuecomment-1684934437
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe the problem is that the commit your nixpkgs channel is based on (`caac0eb`) was made before the PR was merged, thus, not having access to `pdf-sign`.
