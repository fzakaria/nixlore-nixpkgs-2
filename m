From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-vaapi-driver: mark as high priority for collisions
Date: Mon, 21 Mar 2022 07:38:02 +0000
Message-ID: <165064.c1073557398@nixpkgs.nixlore.dev>
In-Reply-To: <165064@nixpkgs.nixlore.dev>
References: <165064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165064#issuecomment-1073557398
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No need to revert that as we simply have no better alternatives, but we should find a way to convey the current situation to users. A short notice saying that `nvidia-vaapi-driver` is still experimental in the release note would be nice.
