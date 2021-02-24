From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.kubernetes does not allow other runtimes than docker
Date: Wed, 24 Feb 2021 15:58:33 +0000
Message-ID: <114247.c785178607@nixpkgs.nixlore.dev>
In-Reply-To: <114247@nixpkgs.nixlore.dev>
References: <114247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114247#issuecomment-785178607
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something along the lines of this, maybe: https://github.com/johanot/nixpkgs/commit/046185c114ce7b0339d52513d9059310004affba .. However, instead of using docker embedded containerd as default, I'd prefer plain containerd. Of course, still with option for opt-out of the defaults.
