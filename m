From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] netbox: 3.5.6 -> 3.5.7 + migration fixes + upgrade NixOS test
Date: Fri, 04 Aug 2023 07:39:46 +0000
Message-ID: <246354.c1665151010@nixpkgs.nixlore.dev>
In-Reply-To: <246354@nixpkgs.nixlore.dev>
References: <246354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246354#issuecomment-1665151010
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@n0emis what did you have in mind for error handling? I'm more inclined to let the `preStart` script as-is, instead of "silently succeeding" if there's an issue.
