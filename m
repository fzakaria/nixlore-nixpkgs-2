From: "vanbeast" <vanbeast@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eddie-ui: init at 2.20.0
Date: Fri, 19 Mar 2021 05:29:39 +0000
Message-ID: <105195.c802568700@nixpkgs.nixlore.dev>
In-Reply-To: <105195@nixpkgs.nixlore.dev>
References: <105195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105195#issuecomment-802568700
X-GitHub-Login: vanbeast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @SuperSandro2000 
Sorry, didn't have time to fix the PR. Now it's updated. Could you please check buildInputs and nativeBuildInputs? It needs mono, openvpn and stunnel at runtime. Is it correct to put them in buildInputs?
