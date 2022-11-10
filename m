From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] stdenvBootstrapTools: fix cycle on aarch64-darwin
Date: Thu, 10 Nov 2022 12:26:29 +0000
Message-ID: <196909.c1310207999@nixpkgs.nixlore.dev>
In-Reply-To: <196909@nixpkgs.nixlore.dev>
References: <196909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196909#issuecomment-1310207999
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm away for a few more days, but I appear to have broken it in #185766 by introducing `otool`.
