From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-vaapi-driver: mark as high priority for collisions
Date: Mon, 21 Mar 2022 07:18:13 +0000
Message-ID: <165064.c1073545978@nixpkgs.nixlore.dev>
In-Reply-To: <165064@nixpkgs.nixlore.dev>
References: <165064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165064#issuecomment-1073545978
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be completely honest, I'm not sure. I just went off which was still currently maintained, and the upstream for `vaapiVdpau` hasn't seen any activity for 10+ years.

I can revert the default commit if necessary. Didn't realize that people were using the vaapiVdpau package (or more accurately, that it would cause conflict, but that makes sense).
