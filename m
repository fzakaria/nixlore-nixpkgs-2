From: "jakehamilton" <jakehamilton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `expressvpn` is not able to connect
Date: Thu, 20 Jul 2023 07:18:10 +0000
Message-ID: <210439.c1643406143@nixpkgs.nixlore.dev>
In-Reply-To: <210439@nixpkgs.nixlore.dev>
References: <210439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210439#issuecomment-1643406143
X-GitHub-Login: jakehamilton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirming that I'm also running into this issue. It seems like `buildFHSEnv` may have had some functionality change. The errors that I'm seeing in the journal have to do with not being able to access `/host`.

Removing the lines from the package like @Yureien suggested doesn't resolve the issue for me, it only avoids the errors thrown in the journal and Express VPN is still unable to connect.
