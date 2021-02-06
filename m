From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nebula: fix internal build version
Date: Sat, 06 Feb 2021 11:50:39 +0000
Message-ID: <112104.c774460647@nixpkgs.nixlore.dev>
In-Reply-To: <112104@nixpkgs.nixlore.dev>
References: <112104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112104#issuecomment-774460647
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we pass those flags in arbitrary ways they get serialized into a string before picked up in bash.
