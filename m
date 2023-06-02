From: "MaxHearnden" <MaxHearnden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot rebuild: failed to extract archive (truncated gzip input)
Date: Fri, 02 Jun 2023 19:14:25 +0000
Message-ID: <229913.c1574200934@nixpkgs.nixlore.dev>
In-Reply-To: <229913@nixpkgs.nixlore.dev>
References: <229913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229913#issuecomment-1574200934
X-GitHub-Login: MaxHearnden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could try appending --show-trace to nixos-rebuild or passing --verbose (multiple times if necessary)
