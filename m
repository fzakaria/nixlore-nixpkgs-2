From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nitter: init at unstable-2021-07-18
Date: Fri, 30 Jul 2021 12:50:24 +0000
Message-ID: <131255.c889870960@nixpkgs.nixlore.dev>
In-Reply-To: <131255@nixpkgs.nixlore.dev>
References: <131255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131255#issuecomment-889870960
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just fixed an issue with the generated configuration file: without quotes around strings, Nitter was not loading correctly values.
