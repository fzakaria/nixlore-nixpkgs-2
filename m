From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apple_sdk: remove cf-private alias
Date: Mon, 01 May 2023 18:06:22 +0000
Message-ID: <229314.c1530026534@nixpkgs.nixlore.dev>
In-Reply-To: <229314@nixpkgs.nixlore.dev>
References: <229314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229314#issuecomment-1530026534
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's only keep `cf-private = self.apple_sdk.frameworks.CoreFoundation;` then.
