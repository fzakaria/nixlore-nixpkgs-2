From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nscd service: fix ordering and start automatically
Date: Tue, 11 Jan 2022 17:31:09 +0000
Message-ID: <154320.c1010196658@nixpkgs.nixlore.dev>
In-Reply-To: <154320@nixpkgs.nixlore.dev>
References: <154320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154320#issuecomment-1010196658
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might actually make sense to start nscd even earlier than multi-user.target but for now this is fine
