From: "samhug" <samhug@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pop-launcher: init at 1.2.1
Date: Wed, 22 Jun 2022 18:55:07 +0000
Message-ID: <176303.c1163491074@nixpkgs.nixlore.dev>
In-Reply-To: <176303@nixpkgs.nixlore.dev>
References: <176303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176303#issuecomment-1163491074
X-GitHub-Login: samhug
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I understand, but for additional systemwide and per-user plugins/scripts other locations are used by pop-launcher https://github.com/pop-os/launcher#plugin-directories
> 
> For non-NixOS systems, this _may_ help, but again, there are other locations were additions plugins/scripts are supposed to be placed. For additional NixOS modules providing plugins/scripts `/usr/lib` does not help either, because on nix systems there is no `/usr/lib`.

That seems reasonable to me - I'll update the PR later today
