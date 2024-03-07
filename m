From: "falkTX" <falkTX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackass: init at v0.2.3
Date: Thu, 07 Mar 2024 23:21:43 +0000
Message-ID: <241989.c1984768920@nixpkgs.nixlore.dev>
In-Reply-To: <241989@nixpkgs.nixlore.dev>
References: <241989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241989#issuecomment-1984768920
X-GitHub-Login: falkTX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the way forward is porting the plugin to DPF. the only missing thing on DPF side is a way to fetch the host name size, which the jackass plugin uses for naming the jack client.
