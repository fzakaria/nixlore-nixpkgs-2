From: "lucc" <lucc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mill does not work without `--no-server`
Date: Wed, 28 Jul 2021 09:06:33 +0000
Message-ID: <131790.c888144477@nixpkgs.nixlore.dev>
In-Reply-To: <131790@nixpkgs.nixlore.dev>
References: <131790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131790#issuecomment-888144477
X-GitHub-Login: lucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Never mind, it was a problem with a stale `out/` folder in my project. I deleted that and now (current) mill works fine without the `--no-server` option.

Sorry for the noise.
