From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: lemmy
Date: Mon, 26 Jun 2023 04:42:19 +0000
Message-ID: <101777.c1606582676@nixpkgs.nixlore.dev>
In-Reply-To: <101777@nixpkgs.nixlore.dev>
References: <101777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101777#issuecomment-1606582676
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Environment variables should ideally not be used for secret, any other process on the machine can see other environment variables from other processes.
The ideal solution here is to make a PR upstream to enable reading secrets from files as well and using loadcredential to read those.

Im travelling now, but should have time to review this soon
