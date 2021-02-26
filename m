From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pipewire: 0.3.21 -> 0.3.23
Date: Fri, 26 Feb 2021 17:16:10 +0000
Message-ID: <114482.c786778584@nixpkgs.nixlore.dev>
In-Reply-To: <114482@nixpkgs.nixlore.dev>
References: <114482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114482#issuecomment-786778584
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot for the update, it's much appreciated! With regards to your comment about waiting for 0.3.23, Fedora's pipewire-0.3.22 package contains [18 (!) backported patches](https://src.fedoraproject.org/rpms/pipewire/blob/4429acfe32f7bf886396d0863a2f11f340684664/f/pipewire.spec#_54), most of them to fix user-facing problems. If you don't want to wait for 0.3.23, it's probably a good idea to use the same patches.
