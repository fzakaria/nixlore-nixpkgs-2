From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liblinear: 2.43 -> 2.46
Date: Mon, 20 Mar 2023 12:26:35 +0000
Message-ID: <221349.c1476135941@nixpkgs.nixlore.dev>
In-Reply-To: <221349@nixpkgs.nixlore.dev>
References: <221349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221349#issuecomment-1476135941
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got it: `fixDarwinDylibNames` is no more necessary on darwin. Could you please remove it?
