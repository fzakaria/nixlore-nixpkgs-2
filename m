From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: fix decrypting credentials after update
Date: Fri, 26 May 2023 10:09:49 +0000
Message-ID: <233369.c1564149347@nixpkgs.nixlore.dev>
In-Reply-To: <233369@nixpkgs.nixlore.dev>
References: <233369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233369#issuecomment-1564149347
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the idea is that it's better than nothing when there's no keyring and they store things in plaintext, except I'm pretty sure it just explodes when there's no keyring? Anyway I'm confused. Also, I think VSCodium does that already by omission...
