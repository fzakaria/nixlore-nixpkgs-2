From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bespokesynth: possible license violation in the derivation
Date: Sat, 13 Nov 2021 13:34:21 +0000
Message-ID: <145607.c968069605@nixpkgs.nixlore.dev>
In-Reply-To: <145607@nixpkgs.nixlore.dev>
References: <145607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145607#issuecomment-968069605
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree we should remove VST2 support by default. If VST2 is enabled we should probably change the license from gpl3Plus to `[ g4l3Plus unfree ]`, possibly creating a custom license in-line to refer to the very specific license used in this case. We have not often removed software from the cache, but we should do that in this case. We can query Hydra for the relevant closures.
