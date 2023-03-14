From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: 0.3.63 -> 0.3.63
Date: Tue, 14 Mar 2023 19:22:57 +0000
Message-ID: <207895.c1468697482@nixpkgs.nixlore.dev>
In-Reply-To: <207895@nixpkgs.nixlore.dev>
References: <207895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207895#issuecomment-1468697482
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yes I will for now use `services.pipewire.config.pipewire` to set this. Though imo we should define extra option on pipewire service for this purpose which is discoverable via https://search.nixos.org/options?channel=22.11&from=0&size=50&sort=relevance&type=packages&query=pipewire.config like `services.pipewire.bell`. At the moment it's really not trivial to find what is the thing that needs to be configured (pipewire) and how it could be done. You need to do forcensic analysis of your whole software stack to find this.
