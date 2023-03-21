From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keyd: add keyd service and test
Date: Tue, 21 Mar 2023 21:49:14 +0000
Message-ID: <221321.c1478631002@nixpkgs.nixlore.dev>
In-Reply-To: <221321@nixpkgs.nixlore.dev>
References: <221321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221321#issuecomment-1478631002
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we've had a look out of curiosity on the hunch that your `DeviceAllow` settings weren't quite right, and also found out that keyd is a bit *strange* in how it writes its runtime files. managed to fix both and added another commit if you want to have it.
