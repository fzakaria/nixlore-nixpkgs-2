From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mesa_23: init at 23.0.1
Date: Tue, 28 Feb 2023 19:10:49 +0000
Message-ID: <217883.c1448717791@nixpkgs.nixlore.dev>
In-Reply-To: <217883@nixpkgs.nixlore.dev>
References: <217883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217883#issuecomment-1448717791
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think what they're saying is that Mesa needs to specifically choose the `drivers` output and other drivers don't, but I think this shouldn't really be a problem - we can just tell the users to use `mesa.drivers`.
