From: "456634" <456634@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Collabora Online Development Edition & Nextcloud support
Date: Sat, 16 Nov 2024 07:16:05 +0000
Message-ID: <218878.c2480460255@nixpkgs.nixlore.dev>
In-Reply-To: <218878@nixpkgs.nixlore.dev>
References: <218878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218878#issuecomment-2480460255
X-GitHub-Login: 456634
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @ambroisie , to be honest, I can’t say too much about this. Generally, I think it’s a good practice to follow the developers’ configuration guidelines initially. As I understand it, nginx respects the order of locations after "^~". Therefore, we apparently need to ensure that this order is also maintained under Nix, which we can achieve using priority. However, why the order of locations isn’t respected under Nix, I unfortunately can’t explain at this point.
