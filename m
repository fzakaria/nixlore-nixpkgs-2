From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add dataFolder option to vaultwarden service
Date: Wed, 16 Feb 2022 18:43:58 +0000
Message-ID: <159973.c1042014882@nixpkgs.nixlore.dev>
In-Reply-To: <159973@nixpkgs.nixlore.dev>
References: <159973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159973#issuecomment-1042014882
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you bind mount the intented storage to /var/lib/vaultwarden instead of creating an option for it? iirc this kind of options has been problematic in the transmission module because some people want the directory to be created, some other not, some of them want the module to chmod, some other don't and so on.
