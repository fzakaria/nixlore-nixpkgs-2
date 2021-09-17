From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nogroup fixes after #133166
Date: Fri, 17 Sep 2021 18:44:25 +0000
Message-ID: <138315.c922006162@nixpkgs.nixlore.dev>
In-Reply-To: <138315@nixpkgs.nixlore.dev>
References: <138315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138315#issuecomment-922006162
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, by "dynamically allocated user id" in #138027 I thought you were going to use systemd's `DynamicUser`. This is fine for me as well, as long as there's an easy way for me to fix the UID/GID to deterministic values.
