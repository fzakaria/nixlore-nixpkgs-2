From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbsd: Generalize builder to any-bsd setup hook
Date: Thu, 22 Apr 2021 14:11:29 +0000
Message-ID: <119916.c824877009@nixpkgs.nixlore.dev>
In-Reply-To: <119916@nixpkgs.nixlore.dev>
References: <119916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119916#issuecomment-824877009
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh good point! I used to put `-e` everywhere, but that broke things. So `NETBSDSRCDIR` must not actually be needed.
