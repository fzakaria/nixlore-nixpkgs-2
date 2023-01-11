From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Qt5 spring cleaning
Date: Wed, 11 Jan 2023 08:50:29 +0000
Message-ID: <210062.c1378417390@nixpkgs.nixlore.dev>
In-Reply-To: <210062@nixpkgs.nixlore.dev>
References: <210062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210062#issuecomment-1378417390
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Progress: it now fails in identical ways on x86_64-darwin and aarch64-darwin, which means we should be good on the SDK upgrade. The bad news is, it fails because qkvgen segfaults, and I have no idea where to even start debugging it.
