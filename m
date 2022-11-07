From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mod: add reasonable timeout to nm-wait or users get stuck
Date: Mon, 07 Nov 2022 09:13:26 +0000
Message-ID: <199885.c1305308988@nixpkgs.nixlore.dev>
In-Reply-To: <199885@nixpkgs.nixlore.dev>
References: <199885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199885#issuecomment-1305308988
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isn't this just reducing the timeout from 30s to 10s? I don't really mind, but would rather have the hanging `nm-online -s -q` command in NetworkManager-wait-online.service not hang in the first place.
